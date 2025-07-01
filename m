From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Tue, 01 Jul 2025 12:10:37 +0000
Message-ID: <419026.c3023728661@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3023728661
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419026`
Commit: `c4103d9b85396c3bd7db2fcc1b23947caefc0c43`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- jetbrains.clion

  :white_check_mark: 8 packages built:

- jetbrains.goland
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.phpstorm
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm

---

Error logs: `x86_64-linux`

jetbrains.clion
<pre>/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/bin/ltedit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/python-ce/helpers/typeshed/scripts/generate_proto_stubs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/python-ce/helpers/typeshed/scripts/sync_tensorflow_protobuf_stubs.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/python-ce/helpers/typeshed/scripts/sync_s2clientprotocol_protobuf_stubs.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/python-ce/helpers/py3only/docutils/writers/odf_odt/prepstyles.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/python-ce/helpers/py3only/docutils/utils/smartquotes.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/python-ce/helpers/py3only/docutils/utils/math/math2html.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/python-ce/helpers/pycodestyle.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/python-ce/helpers/pycodestyle-2.10.0.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/linux_and_mac/compile_linux.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/linux_and_mac/compile_mac.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/linux_and_mac/compile_linux_aarch64.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/clion-radler/tools/profiler/dotMemory.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/clion-radler/tools/profiler/dotTrace.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/clion-radler/DotFiles/runtime-dotnet.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/clion-radler/DotFiles/Rider.Backend.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/remote-dev-server/bin/launcher.sh.orig: interpreter directive changed from "#!/bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
/nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/clion/plugins/remote-dev-server/bin/launcher.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/gyjjnms77m5dfr2jnr73j1qs3f9d1fsj-clion-2025.1.3/bin
patchelf: missing ELF header</pre>
