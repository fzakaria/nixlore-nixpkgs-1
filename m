From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.fireworks-ai: 0.15.13 -> 0.17.16
Date: Mon, 23 Jun 2025 21:37:43 +0000
Message-ID: <416762.rc2162573034@nixpkgs.nixlore.dev>
In-Reply-To: <416762.rc2162447037@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev> <416762.rc2162447037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762#discussion_r2162573034
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto-rust-codec/default.nix b/pkgs/development/python-modules/betterproto-rust-codec/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "betterproto-rust-codec";
> +  version = "0.1.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "124C41p";
> +    repo = "betterproto-rust-codec";
> +    rev = "v${version}";

I think you forgot to push.
