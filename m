From: "Harbiinger" <Harbiinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] New package ankama-launcher
Date: Tue, 20 Aug 2024 11:35:54 +0000
Message-ID: <336028.rc1723162317@nixpkgs.nixlore.dev>
In-Reply-To: <336028.rc1723038636@nixpkgs.nixlore.dev>
References: <336028@nixpkgs.nixlore.dev> <336028.rc1723038636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336028#discussion_r1723162317
X-GitHub-Login: Harbiinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +let
> +  pname = "ankama-launcher";
> +  version = "3.12.17";
> +
> +  src = fetchurl {
> +    url = "https://download.ankama.com/launcher/full/linux";
> +    sha256 = "693cd3411c08a4ff3bae7fc627de7ccbd9ca6e4b99d706a2d9ae283412c9edb5";
> +    curlOptsList = [ "-A" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36" "-L"];

yes if it is not present curl can't download the file (http error 403)
