From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbset: init at 2.1
Date: Fri, 12 Jan 2024 17:40:09 +0000
Message-ID: <280194.rc1450747247@nixpkgs.nixlore.dev>
In-Reply-To: <280194.rc1449245501@nixpkgs.nixlore.dev>
References: <280194@nixpkgs.nixlore.dev> <280194.rc1449245501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280194#discussion_r1450747247
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fb/fbset/package.nix b/pkgs/by-name/fb/fbset/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fbset";
> +  version = "2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "sudipm-mukherjee";
> +    repo = "fbset";
> +    rev = "debian/${finalAttrs.version}-33";

Ok.
