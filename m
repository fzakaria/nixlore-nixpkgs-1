From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satty: init at 0.7.0
Date: Tue, 21 Nov 2023 19:28:16 +0000
Message-ID: <268980.rc1401070468@nixpkgs.nixlore.dev>
In-Reply-To: <268980.rc1400945059@nixpkgs.nixlore.dev>
References: <268980@nixpkgs.nixlore.dev> <268980.rc1400945059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268980#discussion_r1401070468
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satty/package.nix b/pkgs/by-name/sa/satty/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +, gtk4
> +, libadwaita
> +, pango
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "satty";
> +  version = "main-2023-11-21";

Ah, thanks! Yes that does seem like it would work.
