From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart-mail: package and configure webadmin
Date: Mon, 15 Jul 2024 11:28:13 +0000
Message-ID: <314820.rc1677677449@nixpkgs.nixlore.dev>
In-Reply-To: <314820.rc1677153580@nixpkgs.nixlore.dev>
References: <314820@nixpkgs.nixlore.dev> <314820.rc1677153580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314820#discussion_r1677677449
X-GitHub-Login: SuperSandro2000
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

The steps seem pretty straight forward https://github.com/stalwartlabs/webadmin/blob/main/.github/workflows/build.yml#L26-L46

Also the release cycle seems to be not tied to the actual server.
