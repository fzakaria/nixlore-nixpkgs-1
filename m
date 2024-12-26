From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Thu, 26 Dec 2024 11:52:08 +0000
Message-ID: <367248.rc1897873189@nixpkgs.nixlore.dev>
In-Reply-To: <367248.rc1897088766@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.rc1897088766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1897873189
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  version = "4.4-01";
> +  pname = "imager";
> +
> +  src = fetchurl {
> +    url = "https://dave.oasu.u-bordeaux.fr:5000/5964614a-44f2-47fd-ba18-5f155543044e/imager-last.tgz";

The recommended download link is on [Nextcloud instance](https://sdrive.cnrs.fr/s/BmXHoY3EgbY6Yre), which requires to accept some general terms of use. I could not find a way to download the source from this link with `curl` (see [this discussion ](https://discourse.nixos.org/t/how-download-file-from-an-url-with-special-characters-in-it/57717)). As a workaround, I use the link [from the MacPort package](https://github.com/macports/macports-ports/blob/master/science/imager/Portfile). I don't know if the link is stable; but the file name `imager-latest` suggests it is not.
