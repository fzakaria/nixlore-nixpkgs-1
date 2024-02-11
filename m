From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sispmctl: init at 4.11
Date: Sun, 11 Feb 2024 14:34:45 +0000
Message-ID: <288029.rc1485606306@nixpkgs.nixlore.dev>
In-Reply-To: <288029.patch.57da038a87c2@nixpkgs.nixlore.dev>
References: <288029@nixpkgs.nixlore.dev> <288029.patch.57da038a87c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288029#discussion_r1485606306
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sispmctl/package.nix b/pkgs/by-name/si/sispmctl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +    libusb-compat-0_1
> +  ];
> +
> +  buildInputs = [ ];
> +
> +  meta = with lib; {

Please add `mainProgram` even if it's the same as `pname`.
