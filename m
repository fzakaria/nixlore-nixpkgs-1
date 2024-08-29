From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: add linux support, 0.56.1 -> 0.56.2
Date: Thu, 29 Aug 2024 03:35:08 +0000
Message-ID: <338080.rc1735523737@nixpkgs.nixlore.dev>
In-Reply-To: <338080.patch.a88dc205be58@nixpkgs.nixlore.dev>
References: <338080@nixpkgs.nixlore.dev> <338080.patch.a88dc205be58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338080#discussion_r1735523737
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swiftlint/package.nix b/pkgs/by-name/sw/swiftlint/package.nix
> @@ -36,7 +44,6 @@ stdenvNoCC.mkDerivation rec {
>      license = licenses.mit;
>      mainProgram = "swiftlint";
>      maintainers = with maintainers; [ matteopacini ];
> -    platforms = platforms.darwin;

```suggestion
    platforms = platforms.all;
```
