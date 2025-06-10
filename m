From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at 1.4.3
Date: Tue, 10 Jun 2025 14:45:31 +0000
Message-ID: <414010.c2959544380@nixpkgs.nixlore.dev>
In-Reply-To: <414010@nixpkgs.nixlore.dev>
References: <414010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414010#issuecomment-2959544380
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/AlexanderVanhee/Gradia/blob/0a66322a2ddd7152035802c7b0ed95a7001b6333/gradia/overlay/drawing_overlay.py#L215
> 
> This should probably be `**accent`, not `*accent`.
> 
> https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/method.StyleManager.get_accent_color_rgba.html https://docs.gtk.org/gdk4/struct.RGBA.html https://pycairo.readthedocs.io/en/latest/reference/context.html#cairo.Context.set_source_rgba

But how does it work in the flatpak? Shouldn't it then also log an error there?
