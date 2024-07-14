From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago: init at 0.5.0
Date: Sun, 14 Jul 2024 21:07:11 +0000
Message-ID: <326692.rc1677205340@nixpkgs.nixlore.dev>
In-Reply-To: <326692.rc1677195723@nixpkgs.nixlore.dev>
References: <326692@nixpkgs.nixlore.dev> <326692.rc1677195723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326692#discussion_r1677205340
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +  extraPkgs = pkgs: [
> +    pkgs.xsel
> +    pkgs.xclip
> +    pkgs.mtdev

I've added the ability to override, and an `archipelago-minecraft` package that adds the JDK. Please let me know if this works for you!
