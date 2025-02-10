From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proftpd: init
Date: Mon, 10 Feb 2025 15:50:59 +0000
Message-ID: <379111.rc1949377823@nixpkgs.nixlore.dev>
In-Reply-To: <379111.rc1949370957@nixpkgs.nixlore.dev>
References: <379111@nixpkgs.nixlore.dev> <379111.rc1949370957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379111#discussion_r1949377823
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proftpd/package.nix b/pkgs/by-name/pr/proftpd/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "proftpd";
> +  version = "1.3.8c";
> +
> +  src = fetchFromGitHub {
> +    owner = "proftpd";
> +    repo = "proftpd";
> +    rev = "v${finalAttrs.version}";

what do you mean?
