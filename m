From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxedid: init at 0.0.33
Date: Mon, 28 Oct 2024 20:47:58 +0000
Message-ID: <345711.rc1819742007@nixpkgs.nixlore.dev>
In-Reply-To: <345711.patch.3fc24ecf34df@nixpkgs.nixlore.dev>
References: <345711@nixpkgs.nixlore.dev> <345711.patch.3fc24ecf34df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345711#discussion_r1819742007
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wx/wxedid/package.nix b/pkgs/by-name/wx/wxedid/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  wxGTK32,
> +  makeWrapper,
> +  gsettings-desktop-schemas,
> +  gtk3,
> +}:

Please reformat using `nixfmt-rfc-style`
