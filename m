From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] katrain: init at v1.17.0
Date: Fri, 13 Jun 2025 07:25:09 +0000
Message-ID: <408590.c2969370882@nixpkgs.nixlore.dev>
In-Reply-To: <408590@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590#issuecomment-2969370882
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python gives me this error:
```
Python 3.12.10 (main, Apr  8 2025, 11:35:47) [GCC 14.2.1 20250322] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import kivymd
[INFO   ] [Logger      ] Record log in /home/marie/.kivy/logs/kivy_25-06-13_1.txt
[INFO   ] [Kivy        ] v2.3.1
[INFO   ] [Kivy        ] Installed at "/nix/store/g5na9p8x5r0qfyz98rq1n3rbgbfw5xxf-python3.13-kivy-2.3.1/lib/python3.13/site-packages/kivy/__init__.py"
[INFO   ] [Python      ] v3.12.10 (main, Apr  8 2025, 11:35:47) [GCC 14.2.1 20250322]
[INFO   ] [Python      ] Interpreter at "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python"
[INFO   ] [Logger      ] Purge log fired. Processing...
[INFO   ] [Logger      ] Purge finished!
[INFO   ] [KivyMD      ] 1.1.1, git-Unknown, 2022-10-13 (installed at "/nix/store/5prvh59y4rp41bsvqyv3h0kdrpi2i5by-python3.13-kivymd-1.1.1/lib/python3.13/site-packages/kivymd/__init__.py")
[INFO   ] [Factory     ] 195 symbols loaded
 Traceback (most recent call last):
   File "<stdin>", line 1, in <module>
   File "/nix/store/5prvh59y4rp41bsvqyv3h0kdrpi2i5by-python3.13-kivymd-1.1.1/lib/python3.13/site-packages/kivymd/__init__.py", line 66, in <module>
     import kivymd.font_definitions  # NOQA
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   File "/nix/store/5prvh59y4rp41bsvqyv3h0kdrpi2i5by-python3.13-kivymd-1.1.1/lib/python3.13/site-packages/kivymd/font_definitions.py", line 10, in <module>
     from kivy.core.text import LabelBase
   File "/nix/store/g5na9p8x5r0qfyz98rq1n3rbgbfw5xxf-python3.13-kivy-2.3.1/lib/python3.13/site-packages/kivy/core/text/__init__.py", line 85, in <module>
     from kivy.graphics.texture import Texture
   File "/nix/store/g5na9p8x5r0qfyz98rq1n3rbgbfw5xxf-python3.13-kivy-2.3.1/lib/python3.13/site-packages/kivy/graphics/__init__.py", line 89, in <module>
     from kivy.graphics.instructions import Callback, Canvas, CanvasBase, \
 ModuleNotFoundError: No module named 'kivy.graphics.instructions'
```
