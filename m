From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] affine: 0.18.1 -> 0.19.6
Date: Thu, 23 Jan 2025 15:38:50 +0000
Message-ID: <376156.rc1927192297@nixpkgs.nixlore.dev>
In-Reply-To: <376156.patch.a40c55f88f8e@nixpkgs.nixlore.dev>
References: <376156@nixpkgs.nixlore.dev> <376156.patch.a40c55f88f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376156#discussion_r1927192297
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -35,212 +35,205 @@ let
> [...]
> -            "aarch64-linux"
> -            "x86_64-darwin"
> -            "x86_64-linux"
> -          ];
> -          sourceProvenance = [ lib.sourceTypes.fromSource ];
> -        }
> -        // lib.optionalAttrs hostPlatform.isLinux {
> -          mainProgram = finalAttrs.binName;

In linux we have mainProgram but in macOS we have no this.
Should we keep this or remove this?
