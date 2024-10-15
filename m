From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] desed: 1.2.1 -> 1.2.2
Date: Tue, 15 Oct 2024 17:35:08 +0000
Message-ID: <348746.rc1801640178@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746#discussion_r1801640178
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desed/package.nix b/pkgs/by-name/de/desed/package.nix
> @@ -3,22 +3,21 @@
>    rustPlatform,
>    fetchFromGitHub,
>  }:
> -
>  rustPlatform.buildRustPackage {

```suggestion
rustPlatform.buildRustPackage rec {
```
