From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-gtk-theme: unstable-2022-07-26 -> 23.11.23
Date: Thu, 30 Nov 2023 16:56:20 +0000
Message-ID: <271220.rc1410966679@nixpkgs.nixlore.dev>
In-Reply-To: <271220.patch.d30f0a66eb74@nixpkgs.nixlore.dev>
References: <271220@nixpkgs.nixlore.dev> <271220.patch.d30f0a66eb74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271220#discussion_r1410966679
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/artwork/deepin-gtk-theme/default.nix b/pkgs/desktops/deepin/artwork/deepin-gtk-theme/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "23.11.23";
>  
>    src = fetchFromGitHub {
>      owner = "linuxdeepin";
>      repo = "deepin-gtk-theme";
>      rev = "5ac53cbdfba4e6804451605db726876a3be9fb07";
> -    sha256 = "sha256-NJ5URKYs4rVzddXxkwJK9ih40f8McVEbj3G1tPFAiMs";
> +    hash = "sha256-NJ5URKYs4rVzddXxkwJK9ih40f8McVEbj3G1tPFAiMs=";

No hash nor rev changes, doesn't look right...
