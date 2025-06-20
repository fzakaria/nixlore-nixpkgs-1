From: "peromage" <peromage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rime-wanxiang: add data updater
Date: Fri, 20 Jun 2025 05:40:18 +0000
Message-ID: <418310.rc2158092255@nixpkgs.nixlore.dev>
In-Reply-To: <418310.rc2158007802@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev> <418310.rc2158007802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310#discussion_r2158092255
X-GitHub-Login: peromage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-wanxiang/package-pro.nix b/pkgs/by-name/ri/rime-wanxiang/package-pro.nix
> @@ -0,0 +1,113 @@
> [...]
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "rime-wanxiang-pro";
> +  version = "7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "amzxyz";
> +    repo = "rime_wanxiang_pro";

Lol. I hope this is the last time he announces breaking changes.
