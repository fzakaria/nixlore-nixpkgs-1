From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago: init at 0.5.0
Date: Sun, 14 Jul 2024 21:00:52 +0000
Message-ID: <326692.rc1677204460@nixpkgs.nixlore.dev>
In-Reply-To: <326692.rc1677195723@nixpkgs.nixlore.dev>
References: <326692@nixpkgs.nixlore.dev> <326692.rc1677195723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326692#discussion_r1677204460
X-GitHub-Login: MinerSebas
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

Valid Point. A dedicated variant package or the ability to override would work for me.
