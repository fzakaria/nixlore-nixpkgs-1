From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mapproxy: 2.2.0 -> 3.0.1
Date: Mon, 02 Sep 2024 05:36:02 +0000
Message-ID: <338741.rc1740346579@nixpkgs.nixlore.dev>
In-Reply-To: <338741.patch.d47fe12b6990@nixpkgs.nixlore.dev>
References: <338741@nixpkgs.nixlore.dev> <338741.patch.d47fe12b6990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338741#discussion_r1740346579
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mapproxy/package.nix b/pkgs/by-name/ma/mapproxy/package.nix
> @@ -1,28 +1,37 @@
> [...]
> +  lib,
> +  python3,
> +  fetchFromGitHub,
>  }:
>  
>  with python3.pkgs;
>  buildPythonApplication rec {
>    pname = "MapProxy";

I suggest to change pname name to 'mapproxy'.
