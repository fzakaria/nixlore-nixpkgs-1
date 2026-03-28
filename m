From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Sat, 28 Mar 2026 21:30:22 +0000
Message-ID: <390356.c4148848671@nixpkgs.nixlore.dev>
In-Reply-To: <390356@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#issuecomment-4148848671
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 390356`
Commit: [`fd47a3cceec3e402e1a0533b585f424caea4308c`](https://github.com/NixOS/nixpkgs/commit/fd47a3cceec3e402e1a0533b585f424caea4308c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd47a3cceec3e402e1a0533b585f424caea4308c..pull/390356/head))
Merge: [`278b3a11d0089de071df6020ddd136bb90a98eb6`](https://github.com/NixOS/nixpkgs/commit/278b3a11d0089de071df6020ddd136bb90a98eb6)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/23694653685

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
/nix/build/nix-18894-3201119070/tmp.QAIAvyOQnu /nix/build/nix-18894-3201119070/source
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
/nix/build/nix-5309-2456882198/tmp.Sxv7RbVdJM /nix/build/nix-5309-2456882198/source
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
