From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at 1.4.3
Date: Tue, 10 Jun 2025 12:59:48 +0000
Message-ID: <414010.c2959108476@nixpkgs.nixlore.dev>
In-Reply-To: <414010@nixpkgs.nixlore.dev>
References: <414010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414010#issuecomment-2959108476
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AlexanderVanhee/Gradia/blob/0a66322a2ddd7152035802c7b0ed95a7001b6333/gradia/overlay/drawing_overlay.py#L215

This should probably be `**accent`, not `*accent`. 

https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/method.StyleManager.get_accent_color_rgba.html
https://docs.gtk.org/gdk4/struct.RGBA.html
https://pycairo.readthedocs.io/en/latest/reference/context.html#cairo.Context.set_source_rgba
