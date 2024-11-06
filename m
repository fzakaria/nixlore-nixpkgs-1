From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercury: add maintainer
Date: Wed, 06 Nov 2024 11:43:54 +0000
Message-ID: <350011.rc1830879195@nixpkgs.nixlore.dev>
In-Reply-To: <350011.patch.90190ac71c30@nixpkgs.nixlore.dev>
References: <350011@nixpkgs.nixlore.dev> <350011.patch.90190ac71c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350011#discussion_r1830879195
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mercury/default.nix b/pkgs/development/compilers/mercury/default.nix
> @@ -58,6 +58,6 @@ stdenv.mkDerivation rec {
>      changelog   = "https://dl.mercurylang.org/release/release-notes-${version}.html";
>      license     = lib.licenses.gpl2Only;
>      platforms   = lib.platforms.all;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ Vieta ];

```suggestion
    maintainers = with lib.maintainers; [ vieta ];
```
