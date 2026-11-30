export JAVA_HOME = "${STAGING_LIBDIR_NATIVE}/jvm/openjdk-21-native"

# %25 of total number of local CPU cores
BAZEL_JOBS ??= "HOST_CPUS*.25"

# 25% of total amount of local host RAM
BAZEL_MEM ??= "HOST_RAM*.25"

TS_DL_DIR ??= "${DL_DIR}"

CCACHE_DISABLE = "1"

export HOSTTOOLS_DIR

BAZEL_DIR ?= "${WORKDIR}/bazel"
BAZEL_OUTPUTBASE_DIR ?= "${BAZEL_DIR}/output_base"
BAZEL ?= "${BAZEL_DIR}/bazel"

do_rm_work[prefuncs] += "clean_bazel"
do_clean[prefuncs] += "clean_bazel"
clean_bazel() {
    #  Assure to run `rm -rf ${BAZEL_DIR}' could work
    if [ -d ${BAZEL_DIR} ]; then
        chmod -R +w ${BAZEL_DIR}
    fi

    if [ -d ${S} ]; then
        cd ${S}
        if [ -e ${BAZEL} ] && [ -e ${S}/bazelrc ]; then
            ${BAZEL} clean
        fi
    fi
    rm ${BAZEL_DIR} -rf
}

do_compile:append() {
    #  Assure to run `rm -rf ${BAZEL_DIR}' could work
    chmod -R +w ${BAZEL_DIR}
}
