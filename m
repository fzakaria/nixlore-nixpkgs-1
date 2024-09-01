From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] (deprecated) stardrop: init at 1.2.1
Date: Sun, 01 Sep 2024 14:59:32 +0000
Message-ID: <338661.rc1740135318@nixpkgs.nixlore.dev>
In-Reply-To: <338661.rc1739951442@nixpkgs.nixlore.dev>
References: <338661@nixpkgs.nixlore.dev> <338661.rc1739951442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338661#discussion_r1740135318
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12743,6 +12743,8 @@ with pkgs;
>  
>    sqls = callPackage ../applications/misc/sqls { };
>  
> +  stardrop = callPackage ../by-name/st/stardrop/package.nix { };

> @jh-devv Please don't mark feedback as resolved if they're unresolved.

Oh, sorry, GitHub web had some issues and I couldn't commit the changes. I had to make it an "new commit"

-- Fixed with [b301e6b](https://github.com/NixOS/nixpkgs/pull/338661/commits/b301e6bbdbfdbcd59b3293120586fb035ce5ba19)
