From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-6_0: add patch to fix broken build
Date: Mon, 11 Mar 2024 15:43:11 +0000
Message-ID: <293556.rc1519945197@nixpkgs.nixlore.dev>
In-Reply-To: <293556.rc1515147080@nixpkgs.nixlore.dev>
References: <293556@nixpkgs.nixlore.dev> <293556.rc1515147080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293556#discussion_r1519945197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/6.0.nix b/pkgs/servers/nosql/mongodb/6.0.nix
> @@ -9,6 +9,7 @@ buildMongoDB {
>    version = "6.0.13";
>    sha256 = "sha256-BD3XrTdv4sCa3h37o1A2s3/R0R8zHiR59a4pY0RxLGU=";
>    patches = [
> +    ./fix-gcc-13-ctype-6_0.patch

I mean, is there an upstream commit we can fetch or not?
