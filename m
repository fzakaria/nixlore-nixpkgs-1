From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: 0.5.4 -> 0.6.1
Date: Mon, 20 Nov 2023 12:54:24 +0000
Message-ID: <268602.rc1399161652@nixpkgs.nixlore.dev>
In-Reply-To: <268602.patch.0a58ab81c2a5@nixpkgs.nixlore.dev>
References: <268602@nixpkgs.nixlore.dev> <268602.patch.0a58ab81c2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268602#discussion_r1399161652
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rustic-rs/default.nix b/pkgs/tools/backup/rustic-rs/default.nix
> @@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
>  
>    meta = {
>      homepage = "https://github.com/rustic-rs/rustic";
> -    changelog = "https://github.com/rustic-rs/rustic/blob/${src.rev}/changelog/${version}.txt";
> +    changelog = "https://github.com/rustic-rs/rustic/blob/${src.rev}/changelog/CHANGELOG.md";

Whoops, just noticed that this should be
```
changelog = "https://github.com/rustic-rs/rustic/blob/${src.rev}/CHANGELOG.md";
```
instead 🫠
