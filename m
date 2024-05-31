From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: Fix QTile restart environment
Date: Fri, 31 May 2024 12:21:08 +0000
Message-ID: <299843.c2141961302@nixpkgs.nixlore.dev>
In-Reply-To: <299843@nixpkgs.nixlore.dev>
References: <299843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299843#issuecomment-2141961302
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh you right, added `AnalogueClock` from `qtile_extras.widgets`
```
2024-05-31 14:19:54,244 ERROR libqtile manager.py:restart():L250 Preventing restart because of a configuration error:
Traceback (most recent call last):
  File "/nix/store/jn8bd651xg70rpv9d8b5w5a17ayy4058-python3.11-qtile-0.25.0/lib/python3.11/site-packages/libqtile/core/manager.py", line 248, in restart
    self.config.load()
  File "/nix/store/jn8bd651xg70rpv9d8b5w5a17ayy4058-python3.11-qtile-0.25.0/lib/python3.11/site-packages/libqtile/confreader.py", line 129, in load
    self._reload_config_submodules(path)
  File "/nix/store/jn8bd651xg70rpv9d8b5w5a17ayy4058-python3.11-qtile-0.25.0/lib/python3.11/site-packages/libqtile/confreader.py", line 118, in _reload_config_submodules
    importlib.reload(module)
  File "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 169, in reload
    _bootstrap._exec(spec, module)
  File "<frozen importlib._bootstrap>", line 621, in _exec
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/home/sigmanificient/.config/qtile/core/bar.py", line 1, in <module>
    from qtile_extras import widget
ModuleNotFoundError: No module named 'qtile_extras'
```
