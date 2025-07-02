From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magic-vlsi: fix darwin
Date: Wed, 02 Jul 2025 16:34:34 +0000
Message-ID: <421821.c3028518123@nixpkgs.nixlore.dev>
In-Reply-To: <421821@nixpkgs.nixlore.dev>
References: <421821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421821#issuecomment-3028518123
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421821`

Logs: https://github.com/Emin017/nixpkgs-review-gha/actions/runs/16030625018

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- magic-vlsi

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- magic-vlsi

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- magic-vlsi

---

Error logs: `x86_64-darwin`

magic-vlsi
<pre>(cd /nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/lib/magic/tcl; rm -f tkcon.tcl tkshell.tcl wrapper.tcl toolbar.tcl reorderLayers.tcl console.tcl techbuilder.tcl cellmgr.tcl drcmgr.tcl libmgr.tcl texthelper.tcl tools.tcl mazeroute.tcl strip_reflibs.tcl toolkit.tcl toolkit_rev0.tcl bsitools.tcl socketcmd.tcl readspice.tcl magic.tcl)
for i in tkcon.tcl tkshell.tcl wrapper.tcl toolbar.tcl reorderLayers.tcl console.tcl techbuilder.tcl cellmgr.tcl drcmgr.tcl libmgr.tcl texthelper.tcl tools.tcl mazeroute.tcl strip_reflibs.tcl toolkit.tcl toolkit_rev0.tcl bsitools.tcl socketcmd.tcl readspice.tcl magic.tcl; do \
	cp $i /nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/lib/magic/tcl; done
(cd /nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/lib/magic/tcl; chmod 0755 tkcon.tcl tkshell.tcl)
make[2]: Leaving directory '/private/tmp/nix-build-magic-vlsi-8.3.530.drv-0/source/tcltk'
make[1]: Leaving directory '/private/tmp/nix-build-magic-vlsi-8.3.530.drv-0/source'
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
/nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/lib/magic/tcl/tclmagic.dylib: fixing dylib
checking for references to /private/tmp/nix-build-magic-vlsi-8.3.530.drv-0/ in /nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530...
gzipping man pages under /nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/share/man/
patching script interpreter paths in /nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530
/nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/bin/ext2spice: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash"
/nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/bin/ext2sim: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash"
/nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/bin/magic: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash"
/nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/lib/magic/tcl/strip_reflibs.tcl: interpreter directive changed from "#!/usr/local/bin/tclsh" to "/nix/store/spzdxwna1vywmdadwinlpivx9jldi9a9-tcl-8.6.15/bin/tclsh"
/nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/lib/magic/tcl/tkcon.tcl: interpreter directive changed from "#!/bin/sh" to "/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/sh"
/nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/lib/magic/tcl/tkshell.tcl: interpreter directive changed from "#!/usr/bin/wish" to "/nix/store/ki9cl57y971rp6870q5312933mk4241h-tk-8.6.15/bin/wish"
stripping (with command strip and flags -S) in  /nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/lib /nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/bin
error: install_name_tool: changing install names or rpaths can't be redone for: /nix/store/6ym93csm1l3m59i5vna971hisskpi0p4-magic-vlsi-8.3.530/lib/magic/tcl/tclmagic.dylib (for architecture x86_64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- magic-vlsi
