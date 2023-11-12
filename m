From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickhouse: 23.3.13.6 -> 23.10.3.5
Date: Sun, 12 Nov 2023 13:04:39 +0000
Message-ID: <267033.rc1390406655@nixpkgs.nixlore.dev>
In-Reply-To: <267033.patch.f5d4318214b6@nixpkgs.nixlore.dev>
References: <267033@nixpkgs.nixlore.dev> <267033.patch.f5d4318214b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267033#discussion_r1390406655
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

This is supposed to go to L15, but GH doesn't let me: `rustSupport` doesn't seem to be for blake3 only anymore, and we should check if it still builds at all without it?
