From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Sat, 28 Jun 2025 05:54:03 +0000
Message-ID: <420680.rc2173138699@nixpkgs.nixlore.dev>
In-Reply-To: <420680.patch.e4e1cc33fe66@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev> <420680.patch.e4e1cc33fe66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#discussion_r2173138699
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalanche-cli/package.nix b/pkgs/by-name/av/avalanche-cli/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  proxyVendor = true;
> +  vendorHash = "sha256-F2prsymg2ean7Er/tTYVUrdyOdtMhxk5/pyOJzONrr8=";
> +
> +  doCheck = false;
> +
> +  ldflags = [
> +    "-X=github.com/ava-labs/avalanche-cli/cmd.Version=${version}"

```suggestion
    "-X=github.com/ava-labs/avalanche-cli/cmd.Version=${finalAttrs.version}"
```
