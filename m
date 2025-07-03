From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Correctly force Java font anti-aliasing to gasp mode
Date: Thu, 03 Jul 2025 11:11:43 +0000
Message-ID: <422045.c3031876463@nixpkgs.nixlore.dev>
In-Reply-To: <422045@nixpkgs.nixlore.dev>
References: <422045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422045#issuecomment-3031876463
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422045`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/16048708655

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 19 packages built:

- bluej
- brmodelo
- cie-middleware-linux
- crossfire-gridarta
- crossfire-jxclient
- freeplane
- ganttproject-bin
- greenfoot
- irpf
- jflap
- josm
- kamilalisp
- netbeans
- processing
- structorizer
- tigerjython
- uppaal
- workcraft
- wpcleaner

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 18 packages built:

- bluej
- brmodelo
- cie-middleware-linux
- crossfire-gridarta
- crossfire-jxclient
- freeplane
- ganttproject-bin
- greenfoot
- irpf
- jflap
- josm
- kamilalisp
- netbeans
- processing
- structorizer
- tigerjython
- workcraft
- wpcleaner

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cie-middleware-linux

  :white_check_mark: 8 packages built:

- brmodelo
- irpf
- jflap
- kamilalisp
- netbeans
- structorizer
- tigerjython
- wpcleaner

---

Error logs: `x86_64-darwin`

cie-middleware-linux
<pre>@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sp92lxf4m4fanw21b1xhwlvkmwck8v8m-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation cie-middleware-linux-1.5.9: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'libs/pkcs11/src/CSP/AbilitaCIE.cpp')
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/private/tmp/nix-build-cie-middleware-linux-1.5.9.drv-0/source/libs /private/tmp/nix-build-cie-middleware-linux-1.5.9.drv-0/source
/private/tmp/nix-build-cie-middleware-linux-1.5.9.drv-0/tmp.G7BTaZnJGq /private/tmp/nix-build-cie-middleware-linux-1.5.9.drv-0/source/libs /private/tmp/nix-build-cie-middleware-linux-1.5.9.drv-0/source
Traceback (most recent call last):
  File "/nix/store/gifvzm5alvf2cd8dlhiypskly2gqja26-python3.13-ephemeral-port-reserve-1.1.4/bin/.ephemeral-port-reserve-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/gifvzm5alvf2cd8dlhiypskly2gqja26-python3.13-ephemeral-port-reserve-1.1.4/lib/python3.13/site-packages/ephemeral_port_reserve.py", line 56, in main
    port = reserve(*argv[1:])
  File "/nix/store/gifvzm5alvf2cd8dlhiypskly2gqja26-python3.13-ephemeral-port-reserve-1.1.4/lib/python3.13/site-packages/ephemeral_port_reserve.py", line 33, in reserve
    s.bind((ip, port))
    ~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cie-middleware-linux

  :white_check_mark: 8 packages built:

- brmodelo
- irpf
- jflap
- kamilalisp
- netbeans
- structorizer
- tigerjython
- wpcleaner

---

Error logs: `aarch64-darwin`

cie-middleware-linux
<pre>source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation cie-middleware-linux-1.5.9: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'libs/pkcs11/src/CSP/AbilitaCIE.cpp')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/private/tmp/nix-build-cie-middleware-linux-1.5.9.drv-0/source/libs /private/tmp/nix-build-cie-middleware-linux-1.5.9.drv-0/source
/private/tmp/nix-build-cie-middleware-linux-1.5.9.drv-0/tmp.Tumh3fusKn /private/tmp/nix-build-cie-middleware-linux-1.5.9.drv-0/source/libs /private/tmp/nix-build-cie-middleware-linux-1.5.9.drv-0/source
Traceback (most recent call last):
  File "/nix/store/h8slnkf7fixr8a71m9bm6qd2rzkp2vxq-python3.13-ephemeral-port-reserve-1.1.4/bin/.ephemeral-port-reserve-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/h8slnkf7fixr8a71m9bm6qd2rzkp2vxq-python3.13-ephemeral-port-reserve-1.1.4/lib/python3.13/site-packages/ephemeral_port_reserve.py", line 56, in main
    port = reserve(*argv[1:])
  File "/nix/store/h8slnkf7fixr8a71m9bm6qd2rzkp2vxq-python3.13-ephemeral-port-reserve-1.1.4/lib/python3.13/site-packages/ephemeral_port_reserve.py", line 33, in reserve
    s.bind((ip, port))
    ~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>
