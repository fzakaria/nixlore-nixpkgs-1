From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgs/stdenv/linux/make-bootstrap-tools-cross.ni?= =?utf-8?q?x:_allow_entries_for_t=E2=80=A6?=
Date: Thu, 15 Feb 2024 08:53:05 +0000
Message-ID: <288250.rc1490650713@nixpkgs.nixlore.dev>
In-Reply-To: <288250.patch.a0f80e965c98@nixpkgs.nixlore.dev>
References: <288250@nixpkgs.nixlore.dev> <288250.patch.a0f80e965c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288250#discussion_r1490650713
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
> @@ -12,7 +12,10 @@ let
>      pkgs = releaseLib.pkgsForCross crossSystem system;
>    };
>  in lib.mapAttrs (n: make) (with lib.systems.examples; {
> -  # NOTE: Only add platforms for which there are files in `./bootstrap-files`.
> +  # NOTE: Only add platforms for which there are files in `./bootstrap-files
> +  # of you plan to request the tarball upload soon. See the

```suggestion
  # NOTE: Only add platforms for which there are files in `./bootstrap-files`
  # or for which you plan to request the tarball upload soon. See the
```
