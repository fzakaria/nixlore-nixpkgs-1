From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.0.2 -> 1.1.1, add tests
Date: Wed, 24 Jul 2024 19:08:40 +0000
Message-ID: <329398.rc1690303335@nixpkgs.nixlore.dev>
In-Reply-To: <329398.patch.9e885bb15bef@nixpkgs.nixlore.dev>
References: <329398@nixpkgs.nixlore.dev> <329398.patch.9e885bb15bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329398#discussion_r1690303335
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/datalad/default.nix b/pkgs/applications/version-management/datalad/default.nix
> @@ -1,69 +1,91 @@
> [...]
> +      python-dateutil
> +
> +      # metadata-extra
> +      pyyaml
> +      mutagen
> +      exifread
> +      python-xmp-toolkit
> +      pillow

You add some packages, but for example pyyaml, mutagen and others do not exist in `setup.py`. You need to remove them.
