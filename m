From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: unstable-2023-08-18 -> 0.5.0
Date: Mon, 19 Feb 2024 22:08:38 +0000
Message-ID: <289595.rc1495048064@nixpkgs.nixlore.dev>
In-Reply-To: <289595.patch.07cc28b7bccf@nixpkgs.nixlore.dev>
References: <289595@nixpkgs.nixlore.dev> <289595.patch.07cc28b7bccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289595#discussion_r1495048064
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
> @@ -5,32 +5,26 @@
> [...]
> +  version = "0.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "elkowar";
>      repo = "eww";
> -    rev = "a9a35c1804d72ef92e04ee71555bd9e5a08fa17e";
> -    hash = "sha256-GEysmNDm+olt1WXHzRwb4ZLifkXmeP5+APAN3b81/Og=";
> +    rev = "387d344690903949121040f8a892f946e323c472";

```suggestion
    rev = "v${version}";
```
