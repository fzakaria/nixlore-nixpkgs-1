From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 1.2.1 -> 1.2.2
Date: Sat, 22 Feb 2025 21:30:03 +0000
Message-ID: <384318.rc1966606038@nixpkgs.nixlore.dev>
In-Reply-To: <384318.patch.5fd9608ed4d8@nixpkgs.nixlore.dev>
References: <384318@nixpkgs.nixlore.dev> <384318.patch.5fd9608ed4d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384318#discussion_r1966606038
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-du/default.nix b/pkgs/tools/package-management/nix-du/default.nix
> @@ -49,5 +49,6 @@ rustPlatform.buildRustPackage rec {
>      maintainers = [ maintainers.symphorien ];
>      platforms = platforms.unix;
>      mainProgram = "nix-du";
> +    changelog = "https://github.com/symphorien/nix-du/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/symphorien/nix-du/blob/v${version}/CHANGELOG.md";
```
