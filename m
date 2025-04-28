From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flashlabel-yxwl: init at 1.2.1
Date: Mon, 28 Apr 2025 06:49:01 +0000
Message-ID: <350375.rc2062992786@nixpkgs.nixlore.dev>
In-Reply-To: <350375.patch.899c84efdbe5@nixpkgs.nixlore.dev>
References: <350375@nixpkgs.nixlore.dev> <350375.patch.899c84efdbe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350375#discussion_r2062992786
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashlabel-yxwl/package.nix b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "flashlabel-yxwl";
> +  version = "1.2.1";
> +
> +  src = fetchurl {
> +    url = "https://help.flashlabel.com/helpdesk/attachments/150080666194";

The page you were looking for doesn't exist.
