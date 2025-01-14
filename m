From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: 0.14.0 -> 0.15.0
Date: Tue, 14 Jan 2025 15:27:37 +0000
Message-ID: <373582.rc1915043877@nixpkgs.nixlore.dev>
In-Reply-To: <373582.patch.062a2ef3422a@nixpkgs.nixlore.dev>
References: <373582@nixpkgs.nixlore.dev> <373582.patch.062a2ef3422a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373582#discussion_r1915043877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
> @@ -43,16 +44,16 @@ let
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "alacritty";
> -  version = "0.14.0";
> +  version = "0.15.0";
>  
>    src = fetchFromGitHub {
>      owner = "alacritty";
>      repo = pname;

```suggestion
    repo = "alacritty";
```
