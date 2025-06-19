From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spiffe-helper: init at 0.10.0
Date: Thu, 19 Jun 2025 20:11:46 +0000
Message-ID: <418222.rc2157611194@nixpkgs.nixlore.dev>
In-Reply-To: <418222.patch.c62d6420a2ae@nixpkgs.nixlore.dev>
References: <418222@nixpkgs.nixlore.dev> <418222.patch.c62d6420a2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418222#discussion_r2157611194
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spiffe-helper/package.nix b/pkgs/by-name/sp/spiffe-helper/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "spiffe-helper";
> +  version = "0.10.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "spiffe";
> +    repo = "spiffe-helper";
> +    rev = "v${finalAttrs.version}";

Good spot, thanks
