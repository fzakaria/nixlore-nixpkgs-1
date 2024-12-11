From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mago: init at 0.0.9
Date: Wed, 11 Dec 2024 00:15:35 +0000
Message-ID: <363602.rc1879124136@nixpkgs.nixlore.dev>
In-Reply-To: <363602.rc1876861305@nixpkgs.nixlore.dev>
References: <363602@nixpkgs.nixlore.dev> <363602.rc1876861305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363602#discussion_r1879124136
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "mago";
> +  version = "0.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "carthage-software";
> +    repo = pname;
> +    rev = version;

Yep, see https://github.com/NixOS/nixpkgs/pull/355973
