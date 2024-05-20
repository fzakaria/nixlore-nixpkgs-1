From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Mon, 20 May 2024 14:49:02 +0000
Message-ID: <310701.rc1606882278@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1605123935@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1605123935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1606882278
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,58 @@
> +{
> +  fetchFromGitHub,
> +  python3Packages,
> +  lib,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "zotify";

> ...how that's going to make the diff smaller?

When an override is needed. `protobuf` is already relaxed, thus there is a chance that we need an override for this sooner than later.
