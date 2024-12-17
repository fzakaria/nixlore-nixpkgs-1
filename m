From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Oterm 0.6.9: runtime error: No module named 'textualeffects'
Date: Tue, 17 Dec 2024 23:16:05 +0000
Message-ID: <366021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366021
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
```sh
> oterm                                        
Traceback (most recent call last):
  File "/nix/store/fqlbycsggrl1mz5wwnxghjbbbq31948q-oterm-0.6.9/bin/.oterm-wrapped", line 6, in <module>
    from oterm.cli.oterm import cli
  File "/nix/store/fqlbycsggrl1mz5wwnxghjbbbq31948q-oterm-0.6.9/lib/python3.12/site-packages/oterm/cli/oterm.py", line 7, in <module>
    from oterm.app.oterm import app
  File "/nix/store/fqlbycsggrl1mz5wwnxghjbbbq31948q-oterm-0.6.9/lib/python3.12/site-packages/oterm/app/oterm.py", line 13, in <module>
    from oterm.app.splash import splash
  File "/nix/store/fqlbycsggrl1mz5wwnxghjbbbq31948q-oterm-0.6.9/lib/python3.12/site-packages/oterm/app/splash.py", line 4, in <module>
    from textualeffects.effects import EffectType
ModuleNotFoundError: No module named 'textualeffects'
```
## Steps To Reproduce

Steps to reproduce the behavior:
```nix
    environment.systemPackages = with pkgs; [
      ollama
      oterm
    ];
```
## Notify maintainers

@suhr

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366021
