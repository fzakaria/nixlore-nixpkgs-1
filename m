From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] betterdisplaycli: init at v1.0.1
Date: Fri, 13 Dec 2024 09:51:56 +0000
Message-ID: <364804.rc1883660445@nixpkgs.nixlore.dev>
In-Reply-To: <364804.patch.0744bc190c01@nixpkgs.nixlore.dev>
References: <364804@nixpkgs.nixlore.dev> <364804.patch.0744bc190c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364804#discussion_r1883660445
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betterdisplaycli/package.nix b/pkgs/by-name/be/betterdisplaycli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "betterdisplaycli";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "waydabber";
> +    repo = "betterdisplaycli";
> +    rev = "v${finalAttrs.version}";

`tag = "v${finalAttrs.version}"`
