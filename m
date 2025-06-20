From: "peromage" <peromage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rime-wanxiang: add data updater
Date: Fri, 20 Jun 2025 05:33:27 +0000
Message-ID: <418310.rc2158085715@nixpkgs.nixlore.dev>
In-Reply-To: <418310.rc2157996909@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev> <418310.rc2157996909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310#discussion_r2158085715
X-GitHub-Login: peromage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
> @@ -20,14 +25,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      librime
> +    rime-data

Actually I saw a build error (not fatal) about missing rime essay. Adding `rime-data` makes it disappear but I'm not sure if it's an actual error.
