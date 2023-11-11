From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microbin: import few fixes from PRs
Date: Sat, 11 Nov 2023 21:04:36 +0000
Message-ID: <266554.rc1390286012@nixpkgs.nixlore.dev>
In-Reply-To: <266554.rc1390273675@nixpkgs.nixlore.dev>
References: <266554@nixpkgs.nixlore.dev> <266554.rc1390273675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266554#discussion_r1390286012
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/microbin/default.nix b/pkgs/servers/microbin/default.nix
> @@ -21,6 +23,8 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-7GSgyh2aJ2f8pozoh/0Yxzbk8Wg3JYuqSy/34ywAc2s=";
>  
> +  patches = lib.optionals (!noPatches) [ ./211.patch ./215.patch ];

done, also in the force push made it the same way for the single commit pr, just wanted uniformity here, I described these as PRs so I wanted to do it the PR way instead of commit way :p
