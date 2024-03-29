From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-draw: init at 0.3.0
Date: Fri, 29 Mar 2024 22:28:18 +0000
Message-ID: <300045.c2027792126@nixpkgs.nixlore.dev>
In-Reply-To: <300045@nixpkgs.nixlore.dev>
References: <300045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300045#issuecomment-2027792126
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work on my machine:
```bash
$ LANG=C ~/.cache/nixpkgs-review/pr-300045/results/ascii-draw/bin/ascii-draw
(process:1835145): Gtk-WARNING **: 23:26:11.568: Theme parser error: gtk.css:5:1-128: Failed to import: Error opening file /nix/store/a9m8ms83b4kgv711v200py09vljj5jmq-gnome-themes-extra-3.28/share/themes/Adwaita/gtk-4.0/gtk.css: No such file or directory
Traceback (most recent call last):
  File "/nix/store/h3hn2vn76ilxbgimqv6xvh7p7cvmpq5a-ascii-draw-0.3.0/share/ascii-draw/ascii_draw/main.py", line 156, in do_activate
    self.win = AsciiDrawWindow(application=self)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h3hn2vn76ilxbgimqv6xvh7p7cvmpq5a-ascii-draw-0.3.0/share/ascii-draw/ascii_draw/window.py", line 267, in __init__
    os.makedirs(directory_path, exist_ok=True)
  File "<frozen os>", line 225, in makedirs
PermissionError: [Errno 13] Permission denied: '/palettes'
```
