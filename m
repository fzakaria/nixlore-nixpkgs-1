From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Package_=E2=80=98dpkg-1.22.19=E2=80=99_is_marked_as_broken,_ref?= =?utf-8?q?using_to_evaluate.?=
Date: Sun, 29 Jun 2025 17:00:14 +0000
Message-ID: <421057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421057
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       error: Package ‘dpkg-1.22.19’ in /nix/store/jd4winwrh5h05z0awh233z9daglgyfx1-source/pkgs/by-name/dp/dpkg/package.nix:111 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421057
