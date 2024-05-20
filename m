From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapin: init at 0-unstable-2024-05-20
Date: Mon, 20 May 2024 08:41:15 +0000
Message-ID: <313069.rc1606451257@nixpkgs.nixlore.dev>
In-Reply-To: <313069.patch.ddd0c8f0e140@nixpkgs.nixlore.dev>
References: <313069@nixpkgs.nixlore.dev> <313069.patch.ddd0c8f0e140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313069#discussion_r1606451257
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liblapin/package.nix b/pkgs/by-name/li/liblapin/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  libffcall,
> +  libusb-compat-0_1,
> +  libudev-zero,
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "liblapin";
> +  version = "unstable-2024-05-20";

Please revisit the [unstable version section of the packaging conventions](https://github.com/NixOS/nixpkgs/blob/22b0b89fdb5d38c63adcfc3de2eda15bc8ccda07/pkgs/README.md#package-naming).

```suggestion
  version = "0-unstable-2024-05-20";
```
