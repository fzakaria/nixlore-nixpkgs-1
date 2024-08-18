From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Sun, 18 Aug 2024 20:06:35 +0000
Message-ID: <334286.rc1721047989@nixpkgs.nixlore.dev>
In-Reply-To: <334286.patch.36459caf6823@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev> <334286.patch.36459caf6823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#discussion_r1721047989
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -193,6 +194,7 @@ let
>            hash = "sha256-lDWX69YENZFMu7pyBmavUZaalGvFqbHSHfkwkzmDQaY=";
>          };
>        });
> +
>        # Ceph does not support `cryptography` > 40 yet:
>        # * https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899358602
>        # * Upstream issue: https://tracker.ceph.com/issues/63529

```suggestion
      # * Upstream issue: https://tracker.ceph.com/issues/64213
```
