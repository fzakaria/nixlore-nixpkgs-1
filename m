From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Tue, 22 Apr 2025 18:06:06 +0000
Message-ID: <400417.rc2054604316@nixpkgs.nixlore.dev>
In-Reply-To: <400417.rc2052915050@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev> <400417.rc2052915050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#discussion_r2054604316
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

@SmolPatches you could do something like this: https://github.com/NixOS/nixpkgs/blob/f65abc7ce47c3a07125fa3515c74e3a57422fc06/pkgs/by-name/wr/wrkflw/package.nix#L39
if you could also format your commits accordingly to: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions and/or  https://github.com/nixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions that would be appreciated
