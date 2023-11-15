From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickhouse: 23.3.13.6 -> 23.10.3.5
Date: Wed, 15 Nov 2023 13:40:19 +0000
Message-ID: <267033.rc1394214301@nixpkgs.nixlore.dev>
In-Reply-To: <267033.rc1390406655@nixpkgs.nixlore.dev>
References: <267033@nixpkgs.nixlore.dev> <267033.rc1390406655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267033#discussion_r1394214301
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -6,6 +6,7 @@
>  , ninja
>  , python3
>  , perl
> +, nasm
>  , yasm
>  , nixosTests
>  , darwin

I updated the comment, and verified it still builds without it.
