From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart-mail: package and configure webadmin
Date: Sun, 14 Jul 2024 17:33:43 +0000
Message-ID: <314820.rc1677175399@nixpkgs.nixlore.dev>
In-Reply-To: <314820.rc1677153580@nixpkgs.nixlore.dev>
References: <314820@nixpkgs.nixlore.dev> <314820.rc1677153580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314820#discussion_r1677175399
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -26,6 +27,10 @@ let
>    # https://github.com/stalwartlabs/mail-server/issues/407
>    rocksdb = rocksdb_8_11;
>    version = "0.8.5";
> +  webadmin = fetchurl {
> +    url = "https://github.com/stalwartlabs/webadmin/releases/download/v0.1.8/webadmin.zip";

like i said i am not 100% sure here. lets check if some other stalwart user has an opinion how to approach here.

Also i dont want to block it, just because i dont like it :slightly_smiling_face:
