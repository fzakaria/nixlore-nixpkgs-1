From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apotris: init at 4.1.0
Date: Thu, 26 Sep 2024 01:42:11 +0000
Message-ID: <344427.rc1776183614@nixpkgs.nixlore.dev>
In-Reply-To: <344427.patch.e56f2b60dcae@nixpkgs.nixlore.dev>
References: <344427@nixpkgs.nixlore.dev> <344427.patch.e56f2b60dcae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344427#discussion_r1776183614
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    patchShebangs tools/bin2s.py
> +  '';
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    python3
> +    cmake

Why cmake?
