#!/bin/bash

# function to generate a file describing parameters associated with this build
# arguments:
#  1 - source of this output (gitlab pipeline)
#  2 - high-level command being executed (ctest ..)
generate_job_desc_output() {

  printf "Build source: %s\n" "${1:-unknown}"
  
  printf "\tCI parameters:\n"

  printf "\t\tstage: %s\n" "${CI_JOB_STAGE}"
  printf "\t\tproject: %s\n" "${CI_PROJECT_PATH}"
  printf "\t\tproject URL: %s\n" "${CI_PROJECT_URL}"
  printf "\t\tproject commit ref: %s\n" "${CI_COMMIT_REF_NAME}"
  printf "\t\tjob name: %s\n" "${CI_JOB_NAME}"
  printf "\t\tjob ID: %s\n" "${CI_JOB_ID}"
  printf "\t\tjob URL: %s\n" "${CI_JOB_URL}"
  printf "\t\trunner arch: %s\n" "${CI_RUNNER_EXECUTABLE_ARCH}"
  printf "\t\tdescription: %s\n" "${CI_RUNNER_DESCRIPTION}"
  printf "\t\ttags: %s\n" "${CI_RUNNER_TAGS}"

  printf "\tBuild command:\n\t\t%s\n" "${2:-unknown}"
}
