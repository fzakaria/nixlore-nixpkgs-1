From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] libgit2: drop all old versions
Date: Sat, 24 Feb 2024 19:35:04 +0000
Message-ID: <288149.rc1501687029@nixpkgs.nixlore.dev>
In-Reply-To: <288149.rc1492636641@nixpkgs.nixlore.dev>
References: <288149@nixpkgs.nixlore.dev> <288149.rc1492636641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288149#discussion_r1501687029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1081,6 +1081,7 @@ mapAliases ({
>    trezor_agent = trezor-agent; # Added 2024-01-07
>    trustedGrub = throw "trustedGrub has been removed, because it is not maintained upstream anymore"; # Added 2023-05-10
>    trustedGrub-for-HP = throw "trustedGrub-for-HP has been removed, because it is not maintained upstream anymore"; # Added 2023-05-10
> +  turbogit = throw "turbogit has been removed, as it depends on old version of libgit2 that got removed"; # Added 2024-02-11

> That there is a newer release makes an even stronger case against removing it.

How that? It just proves that the package is unmaintained.

>  It's probably affected by some CVE anyways, so stick an insecure warning into meta and we should be okay to move on until someone takes care of that.

I just move that libgit2 version inside of the package to make it no longer my problem. :)
