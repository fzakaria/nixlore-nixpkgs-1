From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockstream-electrs: init at 0.4.1-unstable-2024-11-25
Date: Sun, 10 Nov 2024 09:28:15 +0000
Message-ID: <318195.rc1835637714@nixpkgs.nixlore.dev>
In-Reply-To: <318195.patch.5ae74b88829e@nixpkgs.nixlore.dev>
References: <318195@nixpkgs.nixlore.dev> <318195.patch.5ae74b88829e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318195#discussion_r1835637714
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blockstream-electrs/package.nix b/pkgs/by-name/bl/blockstream-electrs/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +, rocksdb_8_3
> +, rustPlatform
> +, stdenv
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "blockstream-electrs";
> +  version = "2024-05-29";

```suggestion
  version = "0.4.1-unstable-2024-05-29";
```
