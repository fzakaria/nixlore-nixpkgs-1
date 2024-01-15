From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchmetrics: fix build
Date: Mon, 15 Jan 2024 15:35:15 +0000
Message-ID: <281093.rc1452520275@nixpkgs.nixlore.dev>
In-Reply-To: <281093.rc1452499422@nixpkgs.nixlore.dev>
References: <281093@nixpkgs.nixlore.dev> <281093.rc1452499422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281093#discussion_r1452520275
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/0001-remove-illegal-name-from-extra-dependencies.patch b/pkgs/development/python-modules/torchmetrics/0001-remove-illegal-name-from-extra-dependencies.patch

```
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torchmetrics-1.3.0-py3-none-any.whl
Traceback (most recent call last):
  File "/nix/store/lq6lxp60dvapb70bmidj7cbf7m274081-python-runtime-deps-check-hook.py", line 93, in <module>
    metadata = get_metadata(args.wheel)
               ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/lq6lxp60dvapb70bmidj7cbf7m274081-python-runtime-deps-check-hook.py", line 58, in get_metadata
    metadata = Metadata.from_raw(raw)
               ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/y16vmwsy7c4s870pm6yapqwbm1i59apm-python3.11-packaging-23.2/lib/python3.11/site-packages/packaging/metadata.py", line 722, in from_raw
    raise ExceptionGroup("invalid metadata", exceptions)
packaging.metadata.ExceptionGroup: ('invalid metadata', [InvalidMetadata("'_tests' is invalid for 'provides-extra'")])
```
H'm, idk
