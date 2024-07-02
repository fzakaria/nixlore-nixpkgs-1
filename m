From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calibre uses its own style instead of using adwaita / gnome
Date: Tue, 02 Jul 2024 16:35:47 +0000
Message-ID: <324082.c2203791818@nixpkgs.nixlore.dev>
In-Reply-To: <324082@nixpkgs.nixlore.dev>
References: <324082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324082#issuecomment-2203791818
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem still exist even with this options
```
  environment.sessionVariables = {
    CALIBRE_USE_SYSTEM_THEME = "true";
    QT_STYLE_OVERRIDE = "adwaita";
    QT_WAYLAND_DECORATION = "adwaita";
    QT_QPA_PLATFORMTHEME = "gnome";
    QT_QPA_PLATFORM = "wayland";
  };
```
