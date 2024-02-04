From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwakeonlan: init at 0.8.5
Date: Sun, 04 Feb 2024 11:13:22 +0000
Message-ID: <286251.c1925705699@nixpkgs.nixlore.dev>
In-Reply-To: <286251@nixpkgs.nixlore.dev>
References: <286251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286251#issuecomment-1925705699
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❤️ ➜  nix run .#gwakeonlan
Traceback (most recent call last):
  File "/nix/store/9j3ilq6lkfrbl1rhgl862dy8yybqdzxv-python3.10-gwakeonlan-0.8.5/lib/python3.10/site-packages/gw
akeonlan/app.py", line 39, in startup
    self.ui = UIMain(application=self,
  File "/nix/store/9j3ilq6lkfrbl1rhgl862dy8yybqdzxv-python3.10-gwakeonlan-0.8.5/lib/python3.10/site-packages/gw
akeonlan/ui/main.py", line 57, in __init__
    super().__init__(filename='main.ui')
  File "/nix/store/9j3ilq6lkfrbl1rhgl862dy8yybqdzxv-python3.10-gwakeonlan-0.8.5/lib/python3.10/site-packages/gw
akeonlan/ui/base.py", line 34, in __init__
    self.ui = GtkBuilderLoader(get_ui_file(filename))
  File "/nix/store/9j3ilq6lkfrbl1rhgl862dy8yybqdzxv-python3.10-gwakeonlan-0.8.5/lib/python3.10/site-packages/gw
akeonlan/gtkbuilder_loader.py", line 29, in __init__
    self.builder.add_from_file(ui_filename)
gi.repository.GLib.GError: g-file-error-quark: Failed to open file “/nix/store/cawqhcxl9ar46yws7jvscn64rn052kg2
-python3-3.10.13/share/gwakeonlan/ui/main.ui”: No such file or directory (4)
Traceback (most recent call last):
  File "/nix/store/9j3ilq6lkfrbl1rhgl862dy8yybqdzxv-python3.10-gwakeonlan-0.8.5/lib/python3.10/site-packages/gw
akeonlan/app.py", line 45, in activate
    self.ui.run()
AttributeError: 'NoneType' object has no attribute 'run'
```

Having issues with running it, unsure of what is causing this but I'll try to figure this out when I wake up.
