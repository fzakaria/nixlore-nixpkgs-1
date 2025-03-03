From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbfluxd: init at 1.0
Date: Mon, 03 Mar 2025 16:27:17 +0000
Message-ID: <386604.rc1977814971@nixpkgs.nixlore.dev>
In-Reply-To: <386604.patch.8b1f7e96adca@nixpkgs.nixlore.dev>
References: <386604@nixpkgs.nixlore.dev> <386604.patch.8b1f7e96adca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386604#discussion_r1977814971
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbfluxd/package.nix b/pkgs/by-name/us/usbfluxd/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  libusb1,
> +  libusbmuxd,
> +  usbmuxd,
> +  libplist,
> +}:
> +stdenv.mkDerivation {
> +  pname = "usbfluxd";
> +  version = "v1.0";

https://github.com/NixOS/nixpkgs/blob/fd5ad5c2b662b2367b87b173189b300a7a638261/pkgs/README.md?plain=1#L383-L385

```suggestion
  version = "1.0";
```
