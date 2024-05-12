From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-5_2: 5.2.4 -> 5.2.7
Date: Sun, 12 May 2024 19:56:08 +0000
Message-ID: <310349.rc1597704399@nixpkgs.nixlore.dev>
In-Reply-To: <310349.patch.d550945abb94@nixpkgs.nixlore.dev>
References: <310349@nixpkgs.nixlore.dev> <310349.patch.d550945abb94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310349#discussion_r1597704399
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/5.2.nix b/pkgs/tools/misc/graylog/5.2.nix
> @@ -2,8 +2,8 @@
>  let
>    buildGraylog = callPackage ./graylog.nix {};
>  in buildGraylog {
> -  version = "5.2.4";
> -  sha256 = "sha256-TbZMRMLpYlg6wrsC+tDEk8sLYJ1nwJum/rL30CEGQcw=";
> +  version = "5.2.7";
> +  sha256 = "sha256-so9IHX0r3dmj5wLrLtQgrcXk+hu6E8/1d7wJu1XDcVA=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
