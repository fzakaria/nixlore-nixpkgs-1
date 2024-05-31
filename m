From: "bwkam" <bwkam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Fri, 31 May 2024 00:56:31 +0000
Message-ID: <310701.rc1621555858@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1605123935@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1605123935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1621555858
X-GitHub-Login: bwkam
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

why would we need an override though?
