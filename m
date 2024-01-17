From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-validator: 1.10 -> 1.16
Date: Wed, 17 Jan 2024 21:08:26 +0000
Message-ID: <280118.rc1456487200@nixpkgs.nixlore.dev>
In-Reply-To: <280118.rc1455751420@nixpkgs.nixlore.dev>
References: <280118@nixpkgs.nixlore.dev> <280118.rc1455751420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280118#discussion_r1456487200
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana-validator/default.nix b/pkgs/applications/blockchains/solana-validator/default.nix
> @@ -44,6 +47,8 @@ let
>    version = pinData.version;
>    hash = pinData.hash;
>    cargoHash = pinData.cargoHash;

nice catch. this line should be removed then i will merge this unless there are any objections.
@polachok could you also squash the commits? thx.
