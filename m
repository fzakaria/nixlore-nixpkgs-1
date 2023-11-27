From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 1.5.0 -> 1.7.0
Date: Mon, 27 Nov 2023 23:22:52 +0000
Message-ID: <270396.c1828793728@nixpkgs.nixlore.dev>
In-Reply-To: <270396@nixpkgs.nixlore.dev>
References: <270396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270396#issuecomment-1828793728
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least `wine-wow-wayland-8.2` broke as:

```
/build/source/dlls/winewayland.drv/wayland_keyboard.c:355:10: error: 'XKB_KEY_dead_longsolidusoverlay' undeclared (first use in this function)
  355 |     case XKB_KEY_dead_longsolidusoverlay: return 0x002F;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
