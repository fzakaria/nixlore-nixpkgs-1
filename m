From: "ahmedelgabri" <ahmedelgabri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hub
Date: Sat, 25 Nov 2023 10:01:45 +0000
Message-ID: <263190.c1826270371@nixpkgs.nixlore.dev>
In-Reply-To: <263190@nixpkgs.nixlore.dev>
References: <263190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263190#issuecomment-1826270371
X-GitHub-Login: ahmedelgabri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any update on this? just faced the same problem upgrading my flake on an Intel mac

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/k6xc0dna7nbzblc3pc1vhrfpicijf0s3-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/ljf6zf9xix3mwqc5n20lwxszs3388h1l-439b7699e79471fc789929bcdea2f30bd719963e.patch
patching file etc/hub.fish_completion
applying patch /nix/store/2s4qp7fmcmsypq6kwhm6x5hviizbqr9y-64b291006f208fc7db1d5be96ff7db5535f1d853.patch
patching file etc/hub.bash_completion.sh
patching script interpreter paths in script/
script/github-release: interpreter directive changed from "#!/bin/bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/docker: interpreter directive changed from "#!/bin/bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/bootstrap: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/test: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/changelog: interpreter directive changed from "#!/bin/bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/publish-release: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/get: interpreter directive changed from "#!/bin/bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/cross-compile: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/version: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/build: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/tag-release: interpreter directive changed from "#!/bin/bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/ruby-test: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/coverage: interpreter directive changed from "#!/bin/bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
script/package: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0ly5lpwanagc5qpmnqrw8aqxb4ivw7kf-bash-5.2-p15/bin/bash"
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage .
Building subPackage ./cmd
Building subPackage ./commands
Building subPackage ./coverage
Building subPackage ./fixtures
Building subPackage ./git
Building subPackage ./github
Building subPackage ./internal/assert
Building subPackage ./md2roff
Building subPackage ./md2roff-bin
Building subPackage ./ui
Building subPackage ./utils
Building subPackage ./version
buildPhase completed in 38 seconds
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
ok  	github.com/github/hub/v2/cmd	0.244s
ok  	github.com/github/hub/v2/commands	0.809s
ok  	github.com/github/hub/v2/git	1.215s
2023/11/25 09:54:15 Unable to listen on unix-socket: listen unix /tmp/hub-go.sock: bind: address already in use
FAIL	github.com/github/hub/v2/github	0.316s
FAIL
```
