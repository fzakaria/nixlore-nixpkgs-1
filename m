From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: 1.5.2 -> 1.5.3
Date: Sat, 06 Jul 2024 23:37:57 +0000
Message-ID: <325104.rc1667494133@nixpkgs.nixlore.dev>
In-Reply-To: <325104.patch.fd3e3e524c4d@nixpkgs.nixlore.dev>
References: <325104@nixpkgs.nixlore.dev> <325104.patch.fd3e3e524c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325104#discussion_r1667494133
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24588,8 +24588,6 @@ with pkgs;
>  
>    vencord-web-extension = callPackage ../by-name/ve/vencord/package.nix { buildWebExtension = true; };
>  
> -  vesktop = callPackage ../by-name/ve/vesktop/package.nix { pnpm = pnpm_8; };

i'd prefer this be changed to pnpm_9. alternatively we could call pnpm_9 in our arguments directly
