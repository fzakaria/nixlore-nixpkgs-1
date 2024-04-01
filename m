From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Mon, 01 Apr 2024 07:35:31 +0000
Message-ID: <288895.rc1546053643@nixpkgs.nixlore.dev>
In-Reply-To: <288895.rc1546017153@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.rc1546017153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1546053643
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "rainbowcrack";
> +  version = "1.8-0kali1";
> +
> +  src = fetchFromGitLab {
> +    group = "kalilinux";

can you provide specifics on what is "failed build" ?

I had no issues upacking http://project-rainbowcrack.com/rainbowcrack-1.8-linux64.zip

also gentoo is using this same URL here
https://gitweb.gentoo.org/repo/gentoo.git/tree/app-crypt/rainbowcrack/rainbowcrack-1.8.ebuild
