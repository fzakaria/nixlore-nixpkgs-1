From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: 3.5.9 -> 3.6.6
Date: Mon, 06 Jan 2025 18:08:16 +0000
Message-ID: <367347.rc1904475135@nixpkgs.nixlore.dev>
In-Reply-To: <367347.patch.32186569c9a2@nixpkgs.nixlore.dev>
References: <367347@nixpkgs.nixlore.dev> <367347.patch.32186569c9a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367347#discussion_r1904475135
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/morgen/default.nix b/pkgs/applications/office/morgen/default.nix
> @@ -3,14 +3,14 @@
> [...]
>    src = fetchurl {
>      name = "morgen-${version}.deb";
>      url = "https://dl.todesktop.com/210203cqcj00tw1/versions/${version}/linux/deb";
> -    hash = "sha256-ZKlj/QuQnrqQepsJY6KCROC2fXK/4Py5tmI/FVnRi9w=";
> +    hash = "sha256-kq7g79uKzk9k0RQ2OqHPRJxiHCYceVlfCUQ300rVn5E=";
>    };
> -
> +

You added two spaces in an empty line... Remove them (not the line, just the two spaces.)
