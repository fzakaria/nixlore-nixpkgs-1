From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Mon, 21 Apr 2025 19:46:33 +0000
Message-ID: <400417.rc2052915050@nixpkgs.nixlore.dev>
In-Reply-To: <400417.patch.36d605e6d357@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev> <400417.patch.36d605e6d357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#discussion_r2052915050
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sui/package.nix b/pkgs/by-name/su/sui/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +        Sui, a next-generation smart contract platform with high throughput, low latency, and an asset-oriented programming model powered by the Move programming language 
> +        ";
> +        homepage = "https://sui.io/";
> +        license = licenses.asl20;
> +        platforms = [
> +          "aarch64-linux"
> +          "x86_64-linux"
> +        ];

this could be `lib.platforms.linux`.
please refrain from using `with lib` in the meta definition
