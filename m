From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi: 3.122.0 -> 3.137.0
Date: Wed, 06 Nov 2024 20:09:08 +0000
Message-ID: <352221.c2460679136@nixpkgs.nixlore.dev>
In-Reply-To: <352221@nixpkgs.nixlore.dev>
References: <352221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352221#issuecomment-2460679136
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting these failures on x86-64-linux:

Logs
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/f665rzhjmx5z9hwpxy78m8spvczh3m0y-pulumi
source root is pulumi/pkg
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./asset
Building subPackage ./authhelpers
Building subPackage ./backend
Building subPackage ./backend/display
Building subPackage ./backend/display/internal/terminal
Building subPackage ./backend/display/wasm
package github.com/pulumi/pulumi/pkg/v3/backend/display/wasm: build constraints exclude all Go files in /build/pulumi/pkg/backend/display/wasm
Building subPackage ./backend/diy
Building subPackage ./backend/filestate
Building subPackage ./backend/httpstate
Building subPackage ./backend/httpstate/client
Building subPackage ./backend/state
Building subPackage ./cmd/pulumi
Building subPackage ./codegen
Building subPackage ./codegen/cgstrings
Building subPackage ./codegen/convert
Building subPackage ./codegen/docs
Building subPackage ./codegen/dotnet
Building subPackage ./codegen/dotnet/gen_program_test/batch1
github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batch1: no non-test Go files in /build/pulumi/pkg/codegen/dotnet/gen_program_test/batch1
Building subPackage ./codegen/dotnet/gen_program_test/batch2
github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batch2: no non-test Go files in /build/pulumi/pkg/codegen/dotnet/gen_program_test/batch2
Building subPackage ./codegen/dotnet/gen_program_test/batch3
github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batch3: no non-test Go files in /build/pulumi/pkg/codegen/dotnet/gen_program_test/batch3
Building subPackage ./codegen/dotnet/gen_program_test/batch4
github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batch4: no non-test Go files in /build/pulumi/pkg/codegen/dotnet/gen_program_test/batch4
Building subPackage ./codegen/dotnet/gen_program_test/batch5
github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batch5: no non-test Go files in /build/pulumi/pkg/codegen/dotnet/gen_program_test/batch5
Building subPackage ./codegen/dotnet/gen_program_test/batch6
github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batch6: no non-test Go files in /build/pulumi/pkg/codegen/dotnet/gen_program_test/batch6
Building subPackage ./codegen/dotnet/gen_program_test/batchyaml
github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batchyaml: no non-test Go files in /build/pulumi/pkg/codegen/dotnet/gen_program_test/batchyaml
Building subPackage ./codegen/gen_program_test
Building subPackage ./codegen/go
Building subPackage ./codegen/go/gen_program_test/batch1
github.com/pulumi/pulumi/pkg/v3/codegen/go/gen_program_test/batch1: no non-test Go files in /build/pulumi/pkg/codegen/go/gen_program_test/batch1
Building subPackage ./codegen/go/gen_program_test/batch2
github.com/pulumi/pulumi/pkg/v3/codegen/go/gen_program_test/batch2: no non-test Go files in /build/pulumi/pkg/codegen/go/gen_program_test/batch2
Building subPackage ./codegen/go/gen_program_test/batch3
github.com/pulumi/pulumi/pkg/v3/codegen/go/gen_program_test/batch3: no non-test Go files in /build/pulumi/pkg/codegen/go/gen_program_test/batch3
Building subPackage ./codegen/go/gen_program_test/batch4
github.com/pulumi/pulumi/pkg/v3/codegen/go/gen_program_test/batch4: no non-test Go files in /build/pulumi/pkg/codegen/go/gen_program_test/batch4
Building subPackage ./codegen/go/gen_program_test/batch5
github.com/pulumi/pulumi/pkg/v3/codegen/go/gen_program_test/batch5: no non-test Go files in /build/pulumi/pkg/codegen/go/gen_program_test/batch5
Building subPackage ./codegen/go/gen_program_test/batch6
github.com/pulumi/pulumi/pkg/v3/codegen/go/gen_program_test/batch6: no non-test Go files in /build/pulumi/pkg/codegen/go/gen_program_test/batch6
Building subPackage ./codegen/go/gen_program_test/batchyaml
github.com/pulumi/pulumi/pkg/v3/codegen/go/gen_program_test/batchyaml: no non-test Go files in /build/pulumi/pkg/codegen/go/gen_program_test/batchyaml
Building subPackage ./codegen/hcl2/model
Building subPackage ./codegen/hcl2/model/format
Building subPackage ./codegen/hcl2/model/pretty
Building subPackage ./codegen/hcl2/syntax
Building subPackage ./codegen/nodejs
Building subPackage ./codegen/nodejs/gen_program_test/batch1
github.com/pulumi/pulumi/pkg/v3/codegen/nodejs/gen_program_test/batch1: no non-test Go files in /build/pulumi/pkg/codegen/nodejs/gen_program_test/batch1
Building subPackage ./codegen/nodejs/gen_program_test/batch2
github.com/pulumi/pulumi/pkg/v3/codegen/nodejs/gen_program_test/batch2: no non-test Go files in /build/pulumi/pkg/codegen/nodejs/gen_program_test/batch2
Building subPackage ./codegen/nodejs/gen_program_test/batch3
github.com/pulumi/pulumi/pkg/v3/codegen/nodejs/gen_program_test/batch3: no non-test Go files in /build/pulumi/pkg/codegen/nodejs/gen_program_test/batch3
Building subPackage ./codegen/nodejs/gen_program_test/batch4
github.com/pulumi/pulumi/pkg/v3/codegen/nodejs/gen_program_test/batch4: no non-test Go files in /build/pulumi/pkg/codegen/nodejs/gen_program_test/batch4
Building subPackage ./codegen/nodejs/gen_program_test/batch5
github.com/pulumi/pulumi/pkg/v3/codegen/nodejs/gen_program_test/batch5: no non-test Go files in /build/pulumi/pkg/codegen/nodejs/gen_program_test/batch5
Building subPackage ./codegen/nodejs/gen_program_test/batch6
github.com/pulumi/pulumi/pkg/v3/codegen/nodejs/gen_program_test/batch6: no non-test Go files in /build/pulumi/pkg/codegen/nodejs/gen_program_test/batch6
Building subPackage ./codegen/nodejs/gen_program_test/batchyaml
github.com/pulumi/pulumi/pkg/v3/codegen/nodejs/gen_program_test/batchyaml: no non-test Go files in /build/pulumi/pkg/codegen/nodejs/gen_program_test/batchyaml
Building subPackage ./codegen/nodejs/tstypes
Building subPackage ./codegen/pcl
Building subPackage ./codegen/python
Building subPackage ./codegen/python/gen_program_test/batch1
github.com/pulumi/pulumi/pkg/v3/codegen/python/gen_program_test/batch1: no non-test Go files in /build/pulumi/pkg/codegen/python/gen_program_test/batch1
Building subPackage ./codegen/python/gen_program_test/batch2
github.com/pulumi/pulumi/pkg/v3/codegen/python/gen_program_test/batch2: no non-test Go files in /build/pulumi/pkg/codegen/python/gen_program_test/batch2
Building subPackage ./codegen/python/gen_program_test/batch3
github.com/pulumi/pulumi/pkg/v3/codegen/python/gen_program_test/batch3: no non-test Go files in /build/pulumi/pkg/codegen/python/gen_program_test/batch3
Building subPackage ./codegen/python/gen_program_test/batch4
github.com/pulumi/pulumi/pkg/v3/codegen/python/gen_program_test/batch4: no non-test Go files in /build/pulumi/pkg/codegen/python/gen_program_test/batch4
Building subPackage ./codegen/python/gen_program_test/batch5
github.com/pulumi/pulumi/pkg/v3/codegen/python/gen_program_test/batch5: no non-test Go files in /build/pulumi/pkg/codegen/python/gen_program_test/batch5
Building subPackage ./codegen/python/gen_program_test/batch6
github.com/pulumi/pulumi/pkg/v3/codegen/python/gen_program_test/batch6: no non-test Go files in /build/pulumi/pkg/codegen/python/gen_program_test/batch6
Building subPackage ./codegen/python/gen_program_test/batchyaml
github.com/pulumi/pulumi/pkg/v3/codegen/python/gen_program_test/batchyaml: no non-test Go files in /build/pulumi/pkg/codegen/python/gen_program_test/batchyaml
Building subPackage ./codegen/report
Building subPackage ./codegen/schema
Building subPackage ./codegen/testing/test
Building subPackage ./codegen/testing/utils
Building subPackage ./display
Building subPackage ./engine
Building subPackage ./engine/lifecycletest
Building subPackage ./graph
Building subPackage ./graph/dotconv
Building subPackage ./importer
Building subPackage ./operations
Building subPackage ./resource/analyzer
Building subPackage ./resource/deploy
Building subPackage ./resource/deploy/deploytest
Building subPackage ./resource/deploy/providers
Building subPackage ./resource/edit
Building subPackage ./resource/graph
Building subPackage ./resource/provider
Building subPackage ./resource/stack
Building subPackage ./secrets
Building subPackage ./secrets/b64
Building subPackage ./secrets/cloud
Building subPackage ./secrets/passphrase
Building subPackage ./secrets/service
Building subPackage ./testing/integration
Building subPackage ./util
Building subPackage ./util/afero
Building subPackage ./util/cancel
Building subPackage ./util/gsync
Building subPackage ./util/rpcdebug
Building subPackage ./util/testutil
Building subPackage ./util/tracing
Building subPackage ./util/validation
Building subPackage ./version
Building subPackage ./workspace
buildPhase completed in 1 minutes 8 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok      github.com/pulumi/pulumi/pkg/v3/authhelpers     0.011s
ok      github.com/pulumi/pulumi/pkg/v3/backend 0.051s
ok      github.com/pulumi/pulumi/pkg/v3/backend/display 1.187s
ok      github.com/pulumi/pulumi/pkg/v3/backend/display/internal/terminal       0.030s
ok      github.com/pulumi/pulumi/pkg/v3/backend/diy     0.503s
ok      github.com/pulumi/pulumi/pkg/v3/backend/httpstate       12.293s
ok      github.com/pulumi/pulumi/pkg/v3/backend/httpstate/client        0.042s
--- FAIL: TestPulumiPromptRuntimeOptions (0.00s)
    new_test.go:1181: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/new_test.go:1181
                Error:          Received unexpected error:
                                cloning templates repo: Get "https://github.com/pulumi/templates.git/info/refs?service=git-upload-pack": dial tcp: lookup github.com on [::1]:
53: read udp [::1]:38831->[::1]:53: read: connection refused
                Test:           TestPulumiPromptRuntimeOptions
    new_test.go:1183: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/new_test.go:1183
                Error:          Received unexpected error:
                                cloning templates repo: Get "https://github.com/pulumi/templates.git/info/refs?service=git-upload-pack": dial tcp: lookup github.com on [::1]:
53: read udp [::1]:38831->[::1]:53: read: connection refused
                Test:           TestPulumiPromptRuntimeOptions
NAME             LAST UPDATE  RESOURCE COUNT
stack-in-page-1  n/a          n/a
stack-in-page-4  n/a          n/a
stack-in-page-4  n/a          n/a
Planning to move the following resources from organization/test/sourceStack to organization/test/destStack:

  - urn:pulumi:sourceStack::test::d:e:f$a:b:c::name

Successfully moved resources from organization/test/sourceStack to organization/test/destStack
warning: deleting protected resource urn:pulumi:proj::stk::pkg:index:typ::res due to presence of --force
Resource deleted
Resource deleted
Converting from pcl...
Converting to pcl...
Res: 2024-11-06 20:01:39 +0000 UTC
--- FAIL: TestValidateRelativeDirectory (0.00s)
    deployment_settings_utils_test.go:237: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_utils_test.go:237
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_utils_test.go:93
                Error:          Received unexpected error:
                                Get "https://github.com/pulumi/test-repo.git/info/refs?service=git-upload-pack": dial tcp: lookup github.com on [::1]:53: read udp [::1]:41981
->[::1]:53: read: connection refused
                Test:           TestValidateRelativeDirectory
    deployment_settings_utils_test.go:106: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_utils_test.go:106
                Error:          Received unexpected error:
                                invalid relative path goproj
                Test:           TestValidateRelativeDirectory
--- FAIL: TestRepoLookup (0.01s)
    --- FAIL: TestRepoLookup/should_handle_directories_that_are_a_git_repo (0.00s)
        deployment_settings_utils_test.go:237: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_utils_test.go:237
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_utils_test.go:61
                Error:          Received unexpected error:
                                Get "https://github.com/pulumi/test-repo.git/info/refs?service=git-upload-pack": dial tcp: lookup github.com on [::1]:53: read udp [::1]:39553
->[::1]:53: read: connection refused
                Test:           TestRepoLookup/should_handle_directories_that_are_a_git_repo
        deployment_settings_utils_test.go:66: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_utils_test.go:66
                Error:          Object expected to be of type *main.repoLookupImpl, but was *main.noRepoLookupImpl
                Test:           TestRepoLookup/should_handle_directories_that_are_a_git_repo
        deployment_settings_utils_test.go:72: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_utils_test.go:72
                Error:          Not equal: 
                                expected: "goproj/something"
                                actual  : "."
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -goproj/something
                                +.
                Test:           TestRepoLookup/should_handle_directories_that_are_a_git_repo
        deployment_settings_utils_test.go:75: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_utils_test.go:75
                Error:          Not equal: 
                                expected: "refs/heads/master"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -refs/heads/master
                                +
                Test:           TestRepoLookup/should_handle_directories_that_are_a_git_repo
        deployment_settings_utils_test.go:79: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_utils_test.go:79
                Error:          Not equal: 
                                expected: "https://github.com/pulumi/test-repo.git"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -https://github.com/pulumi/test-repo.git
                                +
                Test:           TestRepoLookup/should_handle_directories_that_are_a_git_repo
        deployment_settings_utils_test.go:81: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_utils_test.go:81
                Error:          Not equal: 
                                expected: "/build/pulumi_deployment_settings2967943393"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -/build/pulumi_deployment_settings2967943393
                                +
                Test:           TestRepoLookup/should_handle_directories_that_are_a_git_repo
--foo --bar a filename.txt
filename.txt
Hello filename.txt
--- FAIL: TestDSConfigureGit (0.02s)
    deployment_settings_utils_test.go:237: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_utils_test.go:237
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:131
                Error:          Received unexpected error:
                                Get "https://github.com/pulumi/test-repo.git/info/refs?service=git-upload-pack": dial tcp: lookup github.com on [::1]:53: read udp [::1]:58207
->[::1]:53: read: connection refused
                Test:           TestDSConfigureGit
    --- FAIL: TestDSConfigureGit/using_the_GH_app_already_configured (0.00s)
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:440
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:261
                Error:          Not equal: 
                                expected: "https://github.com/pulumi/test-repo.git"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -https://github.com/pulumi/test-repo.git
                                +
                Test:           TestDSConfigureGit/using_the_GH_app_already_configured
    --- FAIL: TestDSConfigureGit/using_the_GH_app (0.00s)
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:412
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:185
                Error:          Not equal: 
                                expected: "goproj"
                                actual  : "."
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -goproj
                                +.
                Test:           TestDSConfigureGit/using_the_GH_app
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:428
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:185
                Error:          Not equal: 
                                expected: "refs/heads/master"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -refs/heads/master
                                +
                Test:           TestDSConfigureGit/using_the_GH_app
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:440
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:185
                Error:          Not equal: 
                                expected: "https://github.com/pulumi/test-repo.git"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -https://github.com/pulumi/test-repo.git
                                +
                Test:           TestDSConfigureGit/using_the_GH_app
    --- FAIL: TestDSConfigureGit/github_repo_but_the_app_is_not_installed (0.00s)
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:412
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:526
                Error:          Not equal: 
                                expected: "goproj"
                                actual  : "."
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -goproj
                                +.
                Test:           TestDSConfigureGit/github_repo_but_the_app_is_not_installed
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:428
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:526
                Error:          Not equal: 
                                expected: "refs/heads/master"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -refs/heads/master
                                +
                Test:           TestDSConfigureGit/github_repo_but_the_app_is_not_installed
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:440
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:526
                Error:          Not equal: 
                                expected: "https://github.com/pulumi/test-repo.git"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -https://github.com/pulumi/test-repo.git
                                +
                Test:           TestDSConfigureGit/github_repo_but_the_app_is_not_installed
    --- FAIL: TestDSConfigureGit/using_credentials (0.00s)
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:412
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:394
                Error:          Not equal: 
                                expected: "goproj"
                                actual  : "."
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -goproj
                                +.
                Test:           TestDSConfigureGit/using_credentials
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:428
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:394
                Error:          Not equal: 
                                expected: "refs/heads/master"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -refs/heads/master
                                +
                Test:           TestDSConfigureGit/using_credentials
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:440
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:394
                Error:          Not equal: 
                                expected: "https://github.com/pulumi/test-repo.git"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -https://github.com/pulumi/test-repo.git
                                +
                Test:           TestDSConfigureGit/using_credentials
    --- FAIL: TestDSConfigureGit/github_repo_but_the_app_is_not_installed_and_aborts (0.00s)
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:412
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:591
                Error:          Not equal: 
                                expected: "goproj"
                                actual  : "."
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -goproj
                                +.
                Test:           TestDSConfigureGit/github_repo_but_the_app_is_not_installed_and_aborts
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:428
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:591
                Error:          Not equal: 
                                expected: "refs/heads/master"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -refs/heads/master
                                +
                Test:           TestDSConfigureGit/github_repo_but_the_app_is_not_installed_and_aborts
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:440
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:591
                Error:          Not equal: 
                                expected: "https://github.com/pulumi/test-repo.git"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -https://github.com/pulumi/test-repo.git
                                +
                Test:           TestDSConfigureGit/github_repo_but_the_app_is_not_installed_and_aborts
    --- FAIL: TestDSConfigureGit/no_authentication (0.00s)
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:412
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:334
                Error:          Not equal: 
                                expected: "goproj"
                                actual  : "."
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -goproj
                                +.
                Test:           TestDSConfigureGit/no_authentication
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:428
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:334
                Error:          Not equal: 
                                expected: "refs/heads/master"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -refs/heads/master
                                +
                Test:           TestDSConfigureGit/no_authentication
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:440
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:334
                Error:          Not equal: 
                                expected: "https://github.com/pulumi/test-repo.git"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -https://github.com/pulumi/test-repo.git
                                +
                Test:           TestDSConfigureGit/no_authentication
    --- FAIL: TestDSConfigureGit/non_github (0.00s)
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:412
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:647
                Error:          Not equal: 
                                expected: "goproj"
                                actual  : "."
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -goproj
                                +.
                Test:           TestDSConfigureGit/non_github
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:428
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:647
                Error:          Not equal: 
                                expected: "refs/heads/master"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -refs/heads/master
                                +
                Test:           TestDSConfigureGit/non_github
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:440
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:647
                Error:          Not equal: 
                                expected: "https://github.com/pulumi/test-repo.git"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -https://github.com/pulumi/test-repo.git
                                +
                Test:           TestDSConfigureGit/non_github
    --- FAIL: TestDSConfigureGit/using_ssh (0.00s)
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:412
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:458
                Error:          Not equal: 
                                expected: "goproj"
                                actual  : "."
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -goproj
                                +.
                Test:           TestDSConfigureGit/using_ssh
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:428
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:458
                Error:          Not equal: 
                                expected: "refs/heads/master"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -refs/heads/master
                                +
                Test:           TestDSConfigureGit/using_ssh
        deployment_settings_config_test.go:124: 
                Error Trace:    /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:124
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config.go:440
                                                        /build/pulumi/pkg/cmd/pulumi/deployment_settings_config_test.go:458
                Error:          Not equal: 
                                expected: "https://github.com/pulumi/test-repo.git"
                                actual  : ""
                            
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -https://github.com/pulumi/test-repo.git
                                +
                Test:           TestDSConfigureGit/using_ssh
FAIL
FAIL    github.com/pulumi/pulumi/pkg/v3/cmd/pulumi      1.286s
FAIL
```
