From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.fireworks-ai: 0.15.13 -> 0.17.16
Date: Mon, 23 Jun 2025 20:11:07 +0000
Message-ID: <416762.rc2162448268@nixpkgs.nixlore.dev>
In-Reply-To: <416762.patch.e2e861227212@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev> <416762.patch.e2e861227212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762#discussion_r2162448268
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto-rust-codec/default.nix b/pkgs/development/python-modules/betterproto-rust-codec/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "betterproto_rust_codec"
> +  ];
> +
> +  meta = {
> +    description = "Converter between betterproto messages and the Protobuf wire format";
> +    homepage = "https://github.com/124C41p/betterproto-rust-codec/releases/tag/v0.1.1";

`v${version}`
