From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typeinc: 1.0.1 -> 1.0.3
Date: Sat, 28 Jun 2025 08:14:19 +0000
Message-ID: <420706.rc2173169278@nixpkgs.nixlore.dev>
In-Reply-To: <420706.rc2173165255@nixpkgs.nixlore.dev>
References: <420706@nixpkgs.nixlore.dev> <420706.rc2173165255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420706#discussion_r2173169278
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typeinc/package.nix b/pkgs/by-name/ty/typeinc/package.nix
> @@ -8,27 +8,21 @@
> [...]
>  
>    pyproject = true;
> +
>    build-system = [ python3Packages.hatchling ];
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  dependencies = with python3Packages; [

Yes, the author removed these dependencies
