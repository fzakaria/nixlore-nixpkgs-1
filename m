From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-6_0: add patch to fix broken build
Date: Mon, 11 Mar 2024 15:48:49 +0000
Message-ID: <293556.rc1519954040@nixpkgs.nixlore.dev>
In-Reply-To: <293556.rc1515147080@nixpkgs.nixlore.dev>
References: <293556@nixpkgs.nixlore.dev> <293556.rc1515147080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293556#discussion_r1519954040
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/6.0.nix b/pkgs/servers/nosql/mongodb/6.0.nix
> @@ -9,6 +9,7 @@ buildMongoDB {
>    version = "6.0.13";
>    sha256 = "sha256-BD3XrTdv4sCa3h37o1A2s3/R0R8zHiR59a4pY0RxLGU=";
>    patches = [
> +    ./fix-gcc-13-ctype-6_0.patch

No there isn't. I built the patch based on an error message / suggestion that got thown while building the software.
