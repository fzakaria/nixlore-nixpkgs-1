From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] windows11-fonts: init at 10.0.22631.2428-2, windows10-fonts: init at 10.0.19045.2006-1
Date: Tue, 28 May 2024 04:13:38 +0000
Message-ID: <313500.rc1616555026@nixpkgs.nixlore.dev>
In-Reply-To: <313500@nixpkgs.nixlore.dev>
References: <313500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313500#discussion_r1616555026
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/windows-fonts/default.nix b/pkgs/data/fonts/windows-fonts/default.nix
> @@ -0,0 +1,85 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  p7zip,
> +  # To select only certain languages, put a list of strings to `languages`: every key in
> +  # ./${pname}-languages.nix is an optional language
> +  languages ? [ ],

It's more recommand to use `outputs`, see: https://ryantm.github.io/nixpkgs/stdenv/multiple-output/

example here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sh/shanggu-fonts/package.nix
