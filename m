From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.64.0
Date: Sun, 08 Jun 2025 05:35:14 +0000
Message-ID: <385535.rc2134426610@nixpkgs.nixlore.dev>
In-Reply-To: <385535.patch.418252b2bfe8@nixpkgs.nixlore.dev>
References: <385535@nixpkgs.nixlore.dev> <385535.patch.418252b2bfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385535#discussion_r2134426610
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      categories = [ "Utility" ];
> +      comment = "Swiss army knife of lossless video/audio editing";
> +      desktopName = "LosslessCut";
> +      exec = "losslesscut %U";
> +      icon = "scalable";

icon name can be losslesscut if you copy it to losslesscut.svg
