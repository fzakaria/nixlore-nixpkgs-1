From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] base16-schemes: unstable-2024-01-14 -> unstable-2024-06-21
Date: Mon, 24 Jun 2024 19:48:07 +0000
Message-ID: <321853.rc1651538115@nixpkgs.nixlore.dev>
In-Reply-To: <321853.patch.8ea0a2fa2e98@nixpkgs.nixlore.dev>
References: <321853@nixpkgs.nixlore.dev> <321853.patch.8ea0a2fa2e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321853#discussion_r1651538115
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/base16-schemes/default.nix b/pkgs/data/themes/base16-schemes/default.nix
> @@ -7,8 +7,8 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "tinted-theming";
>      repo = "schemes";
> -    rev = "395074124283df993571f2abb9c713f413b76e6e";

This is not the version, but the `version =` line above.
