From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt-openssh-askpass: explicit `meta.mainProgram`
Date: Sun, 29 Oct 2023 15:01:36 +0000
Message-ID: <264054.rc1375453717@nixpkgs.nixlore.dev>
In-Reply-To: <264054.patch.8f1f42449333@nixpkgs.nixlore.dev>
References: <264054@nixpkgs.nixlore.dev> <264054.patch.8f1f42449333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264054#discussion_r1375453717
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix b/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix
> @@ -47,5 +47,6 @@ mkDerivation rec {
>      license = licenses.lgpl21Plus;
>      platforms = platforms.linux;
>      maintainers = teams.lxqt.members;
> +    mainProgram = pname;

A small nit. 😇

```suggestion
    mainProgram = "lxqt-openssh-askpass";
```
