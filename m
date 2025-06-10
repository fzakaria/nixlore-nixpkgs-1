From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: fix cross compliation by patching protobuf
Date: Tue, 10 Jun 2025 14:25:26 +0000
Message-ID: <415591.rc2138050812@nixpkgs.nixlore.dev>
In-Reply-To: <415591.patch.8543e1955ff3@nixpkgs.nixlore.dev>
References: <415591@nixpkgs.nixlore.dev> <415591.patch.8543e1955ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415591#discussion_r2138050812
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -13,7 +13,6 @@
>    zlib,
>    version,
>    hash,
> -  replaceVars,

dead code
