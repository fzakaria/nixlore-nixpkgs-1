From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.polars` version should be 0.20.0 but hash points to a different version
Date: Wed, 10 Jan 2024 16:40:38 +0000
Message-ID: <280031.c1885208488@nixpkgs.nixlore.dev>
In-Reply-To: <280031@nixpkgs.nixlore.dev>
References: <280031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280031#issuecomment-1885208488
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, well spotted! @fabaff @happysalada when I merely update the hash I end up with this error:
```
...
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/py-polars/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
/nix/store/f3g84l92p0njh0gyk1z7cp2k4qnh91ha-diffutils-3.10/bin/diff: /build/source/py-polars/Cargo.lock: No such file or directory
ERROR: Missing Cargo.lock from src. Expected to find it at: /build/source/py-polars/Cargo.lock
Hint: You can use the cargoPatches attribute to add a Cargo.lock manually to the build.
```
