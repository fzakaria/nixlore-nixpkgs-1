From: "sontek" <sontek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snowmachine: 1.0.1 -> 2.0.1
Date: Fri, 01 Dec 2023 03:40:10 +0000
Message-ID: <271347.rc1411565711@nixpkgs.nixlore.dev>
In-Reply-To: <271347.rc1411564123@nixpkgs.nixlore.dev>
References: <271347@nixpkgs.nixlore.dev> <271347.rc1411564123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271347#discussion_r1411565711
X-GitHub-Login: sontek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowmachine/package.nix b/pkgs/by-name/sn/snowmachine/package.nix
> @@ -1,16 +1,16 @@
> -{ buildPythonPackage, lib, click, colorama, fetchPypi, setuptools-git }:
> +{ buildPythonPackage, lib, click, colorama, hatchling, fetchPypi, setuptools-git }:

done
