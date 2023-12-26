From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: add missing dependency
Date: Tue, 26 Dec 2023 00:07:21 +0000
Message-ID: <276812.rc1436169501@nixpkgs.nixlore.dev>
In-Reply-To: <276812.patch.9d1683ffa96b@nixpkgs.nixlore.dev>
References: <276812@nixpkgs.nixlore.dev> <276812.patch.9d1683ffa96b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276812#discussion_r1436169501
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/textext/default.nix b/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
> @@ -58,6 +58,8 @@ python3.pkgs.buildPythonApplication rec {
>      python3.pkgs.lxml
>      python3.pkgs.cssselect
>      python3.pkgs.numpy
> +
> +    python3.pkgs.pygobject3

That is already present on line 57.
