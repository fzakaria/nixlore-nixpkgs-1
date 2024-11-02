From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leddy: Init at 0.1.0-unstable-2024-04-05
Date: Sat, 02 Nov 2024 18:43:17 +0000
Message-ID: <348613.rc1826655801@nixpkgs.nixlore.dev>
In-Reply-To: <348613.patch.8f8932152128@nixpkgs.nixlore.dev>
References: <348613@nixpkgs.nixlore.dev> <348613.patch.8f8932152128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348613#discussion_r1826655801
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leddy/package.nix b/pkgs/by-name/le/leddy/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cargoHash = "sha256-99qPo5Nsu8pLMT5EIpQ/+F0o/00Y5gQ9T0z5+gxUcww=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    hidapi
> +    udev
> +  ];
> +

```suggestion
  doCheck = false; # no tests
```
