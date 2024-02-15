From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsjit: init at 1.3.0
Date: Thu, 15 Feb 2024 21:43:55 +0000
Message-ID: <281087.rc1491705675@nixpkgs.nixlore.dev>
In-Reply-To: <281087.patch.f55675fb07ed@nixpkgs.nixlore.dev>
References: <281087@nixpkgs.nixlore.dev> <281087.patch.f55675fb07ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281087#discussion_r1491705675
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsjit/package.nix b/pkgs/by-name/dn/dnsjit/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ pkg-config autoreconfHook libpcap luajit lmdb libck gnutls lz4 ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Engine for capturing, parsing and replaying DNS";
> +    homepage = "https://www.dns-oarc.net/tools/dnsjit";
> +    license = licenses.gpl3;

please use gpl3Only or gpl3Plus depending on what the upstream license says.
