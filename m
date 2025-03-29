From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curtail: 1.12.0 -> 1.13.0
Date: Sat, 29 Mar 2025 04:02:09 +0000
Message-ID: <394176.c2763076790@nixpkgs.nixlore.dev>
In-Reply-To: <394176@nixpkgs.nixlore.dev>
References: <394176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394176#issuecomment-2763076790
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires a newer libadwaita from https://github.com/NixOS/nixpkgs/pull/386514

```
(curtail:99823): Gtk-CRITICAL **: 00:01:26.513: Error building template class 'CurtailWindow' for an instance of type 'CurtailWindow': .:0:0 Invalid object type 'AdwToggleGroup'
Traceback (most recent call last):
  File "/nix/store/fl2kw0v1lw039k31d4nh7a64spb1g3j6-curtail-1.13.0/share/curtail/curtail/main.py", line 39, in do_activate
    self.win = CurtailWindow(application=self)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fl2kw0v1lw039k31d4nh7a64spb1g3j6-curtail-1.13.0/share/curtail/curtail/window.py", line 66, in __init__
    self.build_ui()
  File "/nix/store/fl2kw0v1lw039k31d4nh7a64spb1g3j6-curtail-1.13.0/share/curtail/curtail/window.py", line 78, in build_ui
    self.menu_button.set_menu_model(window_menu)
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'set_menu_model'
```
