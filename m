From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivebox: fix build
Date: Sat, 09 Mar 2024 07:02:04 +0000
Message-ID: <294430.rc1518493976@nixpkgs.nixlore.dev>
In-Reply-To: <294430.patch.afaf0aaea1e7@nixpkgs.nixlore.dev>
References: <294430@nixpkgs.nixlore.dev> <294430.patch.afaf0aaea1e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294430#discussion_r1518493976
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
> @@ -43,8 +43,21 @@ let
>            rev = "e43f383dae3a35237e42f6acfe1207a8e7e7bdf5";
>            hash = "sha256-NAMa78KhAuoJfp0Cb0Codz84sRfRQ1JhSLNYRI4GBPM=";
>          };
> +
> +        # this dropping django-pytest, which does not build anymore

This line seems to be missing a verb?
