From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Thu, 13 Jun 2024 18:24:38 +0000
Message-ID: <319591.rc1638705886@nixpkgs.nixlore.dev>
In-Reply-To: <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev> <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#discussion_r1638705886
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksoloti/package.nix b/pkgs/by-name/ks/ksoloti/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ksoloti";
> +    repo = "ksoloti";
> +    rev = ksolotiVersion;
> +    sha256 = "sha256-UYxCnEZORpfhaHSl6YohuFiQLPoQ1oyJUL9W6Maf8AE=";
> +  };
> +
> +  libusb = stdenv.mkDerivation rec {

Just for clarity, is there a reason you're using libusb `1.0.19`, e.g incompatability? We already have `1.0.27` packaged under `pkgs.libusb1`.
