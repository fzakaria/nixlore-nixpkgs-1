From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cozy: 1.2.1 -> 1.3.0 (was: apply upstream patch to fix invalidversion issue)
Date: Mon, 04 Mar 2024 09:11:51 +0000
Message-ID: <291400.rc1510826160@nixpkgs.nixlore.dev>
In-Reply-To: <291400.patch.c43a2853d1ca@nixpkgs.nixlore.dev>
References: <291400@nixpkgs.nixlore.dev> <291400.patch.c43a2853d1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291400#discussion_r1510826160
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cozy/default.nix b/pkgs/applications/audio/cozy/default.nix
> @@ -44,6 +46,7 @@ python3Packages.buildPythonApplication rec {
>      cairo
>      gettext
>      gnome.adwaita-icon-theme
> +    libadwaita
>      libdazzle
>      libhandy

```suggestion
```

libhandy can be safely removed now that cozy's using libadwaita.
