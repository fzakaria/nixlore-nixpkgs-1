From: "Dev380" <Dev380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitter: match about page's version string with upstream
Date: Sun, 29 Jun 2025 04:23:42 +0000
Message-ID: <420879.rc2173592889@nixpkgs.nixlore.dev>
In-Reply-To: <420879.rc2173557166@nixpkgs.nixlore.dev>
References: <420879@nixpkgs.nixlore.dev> <420879.rc2173557166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420879#discussion_r2173592889
X-GitHub-Login: Dev380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
> @@ -8,9 +8,13 @@
>  }:
>  
>  buildNimPackage (
> -  finalAttrs: prevAttrs: {
> +  finalAttrs: prevAttrs:

Should be resolved in [56629ea](https://github.com/NixOS/nixpkgs/pull/420879/commits/56629ead4ce9751b76e1f66d96bcb6e8fab5ee74)
