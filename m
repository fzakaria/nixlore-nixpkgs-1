From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-gtk-theme: 2023-06-20 -> 2024-04-28
Date: Mon, 29 Apr 2024 07:39:14 +0000
Message-ID: <307603.rc1582649571@nixpkgs.nixlore.dev>
In-Reply-To: <307603.patch.7a1aa5e1cadd@nixpkgs.nixlore.dev>
References: <307603@nixpkgs.nixlore.dev> <307603.patch.7a1aa5e1cadd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307603#discussion_r1582649571
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/fluent-gtk-theme/default.nix b/pkgs/data/themes/fluent-gtk-theme/default.nix
> @@ -23,13 +23,13 @@ lib.checkListOfEnum "${pname}: tweaks" [ "solid" "float" "round" "blur" "noborde
> [...]
>  stdenvNoCC.mkDerivation rec {
>    inherit pname;
> -  version = "2023-06-20";
> +  version = "2024-04-28";
>  
>    src = fetchFromGitHub {
>      owner = "vinceliuice";
>      repo = pname;

```suggestion
    repo = "fluent-gtk-theme";
```
