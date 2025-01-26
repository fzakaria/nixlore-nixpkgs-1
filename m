From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.skidl: 1.0.0 -> 2.0.1
Date: Sun, 26 Jan 2025 10:24:58 +0000
Message-ID: <376784.rc1929713154@nixpkgs.nixlore.dev>
In-Reply-To: <376784.rc1929610188@nixpkgs.nixlore.dev>
References: <376784@nixpkgs.nixlore.dev> <376784.rc1929610188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376784#discussion_r1929713154
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skidl/default.nix b/pkgs/development/python-modules/skidl/default.nix
> @@ -2,39 +2,59 @@
> [...]
> -    owner = "xesscorp";
> -    repo = "skidl";
> -    rev = version;
> -    sha256 = "1m0hllvmr5nkl4zy8yyzfgw9zmbrrzd5pw87ahd2mq68fjpcaqq5";
> +    owner = "devbisme";
> +    repo = pname;
> +    tag = version;
> +    sha256 = "sha256-EzKtXdQFB6kjaIuCYAsyFPlwmkefb5RJcnpFYCVHHb8=";

Good catch. Fixed.
