From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Sun, 04 May 2025 23:16:52 +0000
Message-ID: <404226.c2849491409@nixpkgs.nixlore.dev>
In-Reply-To: <404226@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#issuecomment-2849491409
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lux-lua:

```
nix log /nix/store/0p2gxmw3a5cc4czgm4s4pnngh7id85is-source.drv

trying https://github.com/nvim-neorocks/lux/archive/v0.1.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
  0     0    0     0    0     0      0      0 --:--:--  0:00:04 --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries
Warning: left.
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retries
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
```

lux-cli:

```
/build/source
Finished cargoCheckHook
checkPhase completed in 2 minutes 56 seconds
Running phase: glibPreInstallPhase
Running phase: installPhase
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/8qy44jhsdl0vyrav3wq5m83agadg3fqg-lux-cli-0.3.13
shrinking /nix/store/8qy44jhsdl0vyrav3wq5m83agadg3fqg-lux-cli-0.3.13/bin/lx
checking for references to /build/ in /nix/store/8qy44jhsdl0vyrav3wq5m83agadg3fqg-lux-cli-0.3.13...
patching script interpreter paths in /nix/store/8qy44jhsdl0vyrav3wq5m83agadg3fqg-lux-cli-0.3.13
stripping (with command strip and flags -S -p) in  /nix/store/8qy44jhsdl0vyrav3wq5m83agadg3fqg-lux-cli-0.3.13/bin
Running phase: installCheckPhase
Executing versionCheckPhase
versionCheckHook: /nix/store/8qy44jhsdl0vyrav3wq5m83agadg3fqg-lux-cli-0.3.13/bin/lux-cli was not found, or is not an executable
```
