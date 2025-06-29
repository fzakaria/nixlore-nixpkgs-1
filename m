From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Sun, 29 Jun 2025 01:06:28 +0000
Message-ID: <420680.rc2173565249@nixpkgs.nixlore.dev>
In-Reply-To: <420680.patch.e4e1cc33fe66@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev> <420680.patch.e4e1cc33fe66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#discussion_r2173565249
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalanche-cli/package.nix b/pkgs/by-name/av/avalanche-cli/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  proxyVendor = true;
> +  vendorHash = "sha256-F2prsymg2ean7Er/tTYVUrdyOdtMhxk5/pyOJzONrr8=";
> +
> +  doCheck = false;
> +
> +  ldflags = [
> +    "-X=github.com/ava-labs/avalanche-cli/cmd.Version=${finalAttrs.version}"

Please test version with https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook if you are overriding it
