From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cinny-desktop: 4.0.3 -> 4.1.0, use hashRouter
Date: Mon, 19 Aug 2024 18:31:02 +0000
Message-ID: <334805.c2297186870@nixpkgs.nixlore.dev>
In-Reply-To: <334805@nixpkgs.nixlore.dev>
References: <334805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334805#issuecomment-2297186870
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's now failing to launch on Wayland (curiously, even with `WAYLAND_DISPLAY` unset):
> 
> ```
> ** (cinny:1305176): WARNING **: 12:11:56.501: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.
> Gtk-Message: 12:11:57.056: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libcolorreload-gtk-module.so: undefined symbol: gtk_module_display_init
> Gtk-Message: 12:11:57.186: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libcolorreload-gtk-module.so: undefined symbol: gtk_module_display_init
> Gdk-Message: 12:11:57.639: Error 71 (Protocol error) dispatching to Wayland display.
> ```

Can't reproduce, launches just fine for me.
