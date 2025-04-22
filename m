From: "SmolPatches" <SmolPatches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Tue, 22 Apr 2025 07:22:38 +0000
Message-ID: <400417.rc2053493918@nixpkgs.nixlore.dev>
In-Reply-To: <400417.rc2052915050@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev> <400417.rc2052915050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#discussion_r2053493918
X-GitHub-Login: SmolPatches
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

Good idea! 
Could you explain why I should avoid from using `with lib` for meta?
Does it have some hidden cost?
I know its not official but this [doc](https://ryantm.github.io/nixpkgs/stdenv/meta/) shows it can make things a lot more easy to digest.
