From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 21:52:16 +0000
Message-ID: <299294.rc1540153347@nixpkgs.nixlore.dev>
In-Reply-To: <299294@nixpkgs.nixlore.dev>
References: <299294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299294#discussion_r1540153347
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/itsycal/default.nix b/pkgs/os-specific/darwin/itsycal/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, unzip
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "itsycal";
> +  version = "0.15.3";
> +
> +  src = fetchurl {

Any specific reason why `fetchurl` used but not `fetchzip`?
