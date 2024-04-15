From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jrl-cmakemodules: init at 0-unstable-2024-04-12
Date: Mon, 15 Apr 2024 06:21:05 +0000
Message-ID: <303339.rc1565231096@nixpkgs.nixlore.dev>
In-Reply-To: <303339.rc1565014044@nixpkgs.nixlore.dev>
References: <303339@nixpkgs.nixlore.dev> <303339.rc1565014044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303339#discussion_r1565231096
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "jrl-cmakemodules";
> +  version = "unstable-2024-04-12";

Ok, thanks !
