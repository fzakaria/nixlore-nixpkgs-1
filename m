From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: configurable compression schema
Date: Sat, 17 Feb 2024 21:58:28 +0000
Message-ID: <289584.rc1493429598@nixpkgs.nixlore.dev>
In-Reply-To: <289584.patch.4b603ad9cd26@nixpkgs.nixlore.dev>
References: <289584@nixpkgs.nixlore.dev> <289584.patch.4b603ad9cd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289584#discussion_r1493429598
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -539,6 +566,8 @@ rec {
>        buildVMMemorySize ? 512
>      , # Time of creation of the image.
>        created ? "1970-01-01T00:00:01Z"
> +    , # Compressor to use. One of: none, gz, zstd.

Needs documentation in the manual, `doc/build-helpers/images/dockertools.section.md`
