From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-draw: 1.0.0 -> 1.1.0
Date: Wed, 07 May 2025 23:35:52 +0000
Message-ID: <404931.c2860761454@nixpkgs.nixlore.dev>
In-Reply-To: <404931@nixpkgs.nixlore.dev>
References: <404931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404931#issuecomment-2860761454
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(ascii-draw:262559): Gtk-CRITICAL **: 19:35:37.141: Error building template class 'AsciiDrawWindow' for an instance of type 'AsciiDrawWindow': .:0:0 Invalid object type 'AdwInlineViewSwitcher'
Traceback (most recent call last):
  File "/nix/store/66r54zb1wzs4fz8ckp8i4bhrw0k67hm3-python3.12-pygobject-3.50.0/lib/python3.12/site-packages/gi/_gtktemplate.py", line 170, in <lambda>
    lambda s: init_template(s, cls, base_init_template)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/66r54zb1wzs4fz8ckp8i4bhrw0k67hm3-python3.12-pygobject-3.50.0/lib/python3.12/site-packages/gi/_gtktemplate.py", line 193, in init_template
    raise RuntimeError(
RuntimeError: Handler 'char_pages_go_back' was declared with @Gtk.Template.Callback but was not present in template
Traceback (most recent call last):
  File "/nix/store/xpw9cygn359vbrad1fsmaz9mvb9wr1ly-ascii-draw-1.1.0/share/ascii-draw/ascii_draw/main.py", line 145, in do_activate
    self.win = AsciiDrawWindow(application=self)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xpw9cygn359vbrad1fsmaz9mvb9wr1ly-ascii-draw-1.1.0/share/ascii-draw/ascii_draw/window.py", line 112, in __init__
    text_direction = self.save_import_button.get_child().get_direction()
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'get_child'
```
