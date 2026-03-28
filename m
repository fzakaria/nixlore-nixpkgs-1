From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Sat, 28 Mar 2026 13:25:28 +0000
Message-ID: <390356.c4148072287@nixpkgs.nixlore.dev>
In-Reply-To: <390356@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#issuecomment-4148072287
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390356`
Commit: [`b65ce4b7ea65a86301c6bad7e83bd5d1ced606a1`](https://github.com/NixOS/nixpkgs/commit/b65ce4b7ea65a86301c6bad7e83bd5d1ced606a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b65ce4b7ea65a86301c6bad7e83bd5d1ced606a1..pull/390356/head))
Merge: [`745f9a58eab6e35e52f8c6599eb2c98ceaf17621`](https://github.com/NixOS/nixpkgs/commit/745f9a58eab6e35e52f8c6599eb2c98ceaf17621)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/23686093007

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gaiasky

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gaiasky

---

Error logs: `x86_64-darwin`

gaiasky
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/jh4p3xi29wmf58ahiwh1z2i02vmdid3d-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/build/nix-5393-1815452156/tmp.OnQAqKdbNq /nix/build/nix-5393-1815452156/source
Traceback (most recent call last):
  File &quot;/nix/store/g7wn0w0fk0gwag342ry7lnb08xnzcrf7-python3.13-ephemeral-port-reserve-1.1.4/bin/.ephemeral-port-reserve-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/g7wn0w0fk0gwag342ry7lnb08xnzcrf7-python3.13-ephemeral-port-reserve-1.1.4/lib/python3.13/site-packages/ephemeral_port_reserve.py&quot;, line 56, in main
    port = reserve(*argv[1:])
  File &quot;/nix/store/g7wn0w0fk0gwag342ry7lnb08xnzcrf7-python3.13-ephemeral-port-reserve-1.1.4/lib/python3.13/site-packages/ephemeral_port_reserve.py&quot;, line 33, in reserve
    s.bind((ip, port))
    ~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gaiasky

---

Error logs: `aarch64-darwin`

gaiasky
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/jh4p3xi29wmf58ahiwh1z2i02vmdid3d-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/build/nix-30441-484749506/tmp.f0x4JcDlON /nix/build/nix-30441-484749506/source
Traceback (most recent call last):
  File &quot;/nix/store/4z37gnxs9zxg9cysxgc8p2fsbjacd27a-python3.13-ephemeral-port-reserve-1.1.4/bin/.ephemeral-port-reserve-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/4z37gnxs9zxg9cysxgc8p2fsbjacd27a-python3.13-ephemeral-port-reserve-1.1.4/lib/python3.13/site-packages/ephemeral_port_reserve.py&quot;, line 56, in main
    port = reserve(*argv[1:])
  File &quot;/nix/store/4z37gnxs9zxg9cysxgc8p2fsbjacd27a-python3.13-ephemeral-port-reserve-1.1.4/lib/python3.13/site-packages/ephemeral_port_reserve.py&quot;, line 33, in reserve
    s.bind((ip, port))
    ~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>
