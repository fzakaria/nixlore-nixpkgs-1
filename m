From: "xamcost" <xamcost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape: fails to launch on aarch64-darwin
Date: Fri, 05 Dec 2025 22:31:18 +0000
Message-ID: <383860.c3618838610@nixpkgs.nixlore.dev>
In-Reply-To: <383860@nixpkgs.nixlore.dev>
References: <383860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383860#issuecomment-3618838610
X-GitHub-Login: xamcost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get a crash as soon as I try opening the app, passing a file or not.

```bash
**
Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Adwaita (gtk-icon-theme-error-quark, 0)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Adwaita (gtk-icon-theme-error-quark, 0)
zsh: abort      inkscape
```

Using `nix-darwin` on macOS 26.1
