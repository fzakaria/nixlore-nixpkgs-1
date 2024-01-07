From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-meta: rename to mihomo
Date: Sun, 07 Jan 2024 13:05:01 +0000
Message-ID: <271658.rc1444002440@nixpkgs.nixlore.dev>
In-Reply-To: <271658.patch.c1ddba9c47b7@nixpkgs.nixlore.dev>
References: <271658@nixpkgs.nixlore.dev> <271658.patch.c1ddba9c47b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271658#discussion_r1444002440
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -152,7 +152,8 @@ mapAliases ({
>    cpp-ipfs-api = cpp-ipfs-http-client; # Project has been renamed. Added 2022-05-15
>    crispyDoom = crispy-doom; # Added 2023-05-01
>    cryptowatch-desktop = throw "Cryptowatch Desktop was sunset on September 30th 2023 and has been removed from nixpkgs"; # Added 2023-12-22
> -  clash = throw "'clash' has been removed, upstream gone. Consider using 'clash-meta' instead."; # added 2023-11-10
> +  clash = throw "'clash' has been removed, upstream gone. Consider using 'mihomo' instead."; # added 2023-11-10
> +  clash-meta = throw "'clash-meta' has been renamed to 'mihomo'"; # added 2023-12-02

By my opinion, this seems enough
