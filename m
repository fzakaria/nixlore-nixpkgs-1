From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inputplumber: init at 0.39.2
Date: Sun, 03 Nov 2024 19:07:36 +0000
Message-ID: <344346.rc1827046731@nixpkgs.nixlore.dev>
In-Reply-To: <344346.patch.11d10df01add@nixpkgs.nixlore.dev>
References: <344346@nixpkgs.nixlore.dev> <344346.patch.11d10df01add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344346#discussion_r1827046731
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inputplumber/package.nix b/pkgs/by-name/in/inputplumber/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  udev,
> +  libiio,
> +  libevdev,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "inputplumber";
> +  version = "0.35.2";

0.36.5 was released by now.
