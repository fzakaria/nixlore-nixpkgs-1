From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gel: 7.3.0 -> 7.7.0
Date: Thu, 26 Jun 2025 21:15:29 +0000
Message-ID: <419762.rc2170026768@nixpkgs.nixlore.dev>
In-Reply-To: <419762.patch.ee6739c28d9f@nixpkgs.nixlore.dev>
References: <419762@nixpkgs.nixlore.dev> <419762.patch.ee6739c28d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419762#discussion_r2170026768
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gel/package.nix b/pkgs/by-name/ge/gel/package.nix
> @@ -16,13 +16,13 @@
> [...]
> +  version = "7.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "geldata";
>      repo = "gel-cli";
>      tag = "v${version}";
> -    hash = "sha256-tMbAU6tlyDcAzUQ8FK0Q0V+LgzHAazETtFuC050hObw=";
> +    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

hash needs to be updated 

see https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-fetchers-updating-source-hashes
