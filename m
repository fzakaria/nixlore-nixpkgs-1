From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clickhouse: Added Kafka engine/Keeper/S3 testcase
Date: Sun, 15 Jun 2025 12:41:06 +0000
Message-ID: <359653.rc2147829149@nixpkgs.nixlore.dev>
In-Reply-To: <359653.rc2132106478@nixpkgs.nixlore.dev>
References: <359653@nixpkgs.nixlore.dev> <359653.rc2132106478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359653#discussion_r2147829149
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -306,7 +306,7 @@ in
>    cinnamon-wayland = runTest ./cinnamon-wayland.nix;
>    cjdns = runTest ./cjdns.nix;
>    clatd = runTest ./clatd.nix;
> -  clickhouse = runTest ./clickhouse.nix;
> +  clickhouse = handleTest ./clickhouse { };

Done.
