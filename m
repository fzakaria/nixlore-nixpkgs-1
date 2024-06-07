From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dub: 1.33.0 -> 1.38.0
Date: Fri, 07 Jun 2024 00:48:33 +0000
Message-ID: <293624.c2153651934@nixpkgs.nixlore.dev>
In-Reply-To: <293624@nixpkgs.nixlore.dev>
References: <293624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293624#issuecomment-2153651934
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
test/0-init-simple.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1fzg4cl3k2n9yq80vg6y1vcmvx3qm682-bash-5.2p26/bin/bash"
test/issue1505-single-file-package-dynamic-library.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1fzg4cl3k2n9yq80vg6y1vcmvx3qm682-bash-5.2p26/bin/bash"
test/issue1003-check-empty-ld-flags.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1fzg4cl3k2n9yq80vg6y1vcmvx3qm682-bash-5.2p26/bin/bash"
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Using pre-existing version file. To force a rebuild, provide an explicit version (first argument) or remove: /build/source/./source/dub/version_.d
No compiler has been found in the PATH. Attempted values: ["dmd", "ldmd2", "gdmd"]
Make sure one of those is in the PATH, or set the `DMD` variable
```

it's possible its because I am using binfmt,  if it works for you, good enough for me :-)
