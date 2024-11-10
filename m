From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jpilot: init at 2.0.2
Date: Sun, 10 Nov 2024 03:27:07 +0000
Message-ID: <350040.rc1835568617@nixpkgs.nixlore.dev>
In-Reply-To: <350040.patch.912167e3e84b@nixpkgs.nixlore.dev>
References: <350040@nixpkgs.nixlore.dev> <350040.patch.912167e3e84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350040#discussion_r1835568617
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pilot-link/package.nix b/pkgs/by-name/pi/pilot-link/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  libpng,
> +  enableLibusb ? true,
> +  libusb-compat-0_1,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "pilot-link";
> +  version = "unstable-2022-09-26";

```suggestion
  version = "0_12_3-unstable-2022-09-26";
```

https://github.com/desrod/pilot-link/tags
