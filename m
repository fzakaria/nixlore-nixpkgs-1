From: "unclamped" <unclamped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vibrantLinux: init at 2.1.10
Date: Thu, 07 Dec 2023 01:16:05 +0000
Message-ID: <272579.rc1418181598@nixpkgs.nixlore.dev>
In-Reply-To: <272579.rc1418170026@nixpkgs.nixlore.dev>
References: <272579@nixpkgs.nixlore.dev> <272579.rc1418170026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272579#discussion_r1418181598
X-GitHub-Login: unclamped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvibrant/package.nix b/pkgs/by-name/li/libvibrant/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "libvibrant";
> +  version = "2100c09";
> +
> +  src = fetchFromGitHub {
> +    owner = "libvibrant";
> +    repo = pname;

Why repeat the name of it if it's the same as the package name?
