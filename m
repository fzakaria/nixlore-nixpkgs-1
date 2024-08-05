From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isync: 1.4.4 -> 1.5.0
Date: Mon, 05 Aug 2024 12:42:05 +0000
Message-ID: <331813.rc1704054688@nixpkgs.nixlore.dev>
In-Reply-To: <331813.patch.0d0de679ced9@nixpkgs.nixlore.dev>
References: <331813@nixpkgs.nixlore.dev> <331813.patch.0d0de679ced9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331813#discussion_r1704054688
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
> @@ -8,20 +8,16 @@
>  
>  stdenv.mkDerivation rec {

Do you mind migrating to the `finalAttrs` pattern while at it?
