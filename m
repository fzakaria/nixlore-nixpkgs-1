From: "lukasngl" <lukasngl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.systemd: init at 0.1.2-unstable-2018-06-11
Date: Sun, 15 Jun 2025 18:56:32 +0000
Message-ID: <416733.rc2148758250@nixpkgs.nixlore.dev>
In-Reply-To: <416733.rc2148315585@nixpkgs.nixlore.dev>
References: <416733@nixpkgs.nixlore.dev> <416733.rc2148315585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416733#discussion_r2148758250
X-GitHub-Login: lukasngl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/systemd/default.nix b/pkgs/development/php-packages/systemd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "systemd";
> +    repo = "php-systemd";
> +    rev = "22cf92a6b54ef4c5c13c301fc97d7a7b1615ee62";
> +    hash = "sha256-UhpE9QXChqKLBqutpQ2Y6neo/ULlJGNojf9DCYJfQMU=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

thanks, for the detailed reply. In hindsight it obvious to use *stable* URLs, now I now they exist :)
