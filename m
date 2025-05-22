From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serigy: init at 1.1
Date: Thu, 22 May 2025 07:25:54 +0000
Message-ID: <409654.r2860091055@nixpkgs.nixlore.dev>
In-Reply-To: <409654@nixpkgs.nixlore.dev>
References: <409654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409654#pullrequestreview-2860091055
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=> ./results/serigy-x86_64-linux/bin/serigy 
Traceback (most recent call last):
  File "/nix/store/fdflnm4gbwjkhm2xy3ql0khlrlz9jy1l-serigy-1.1/bin/.serigy-wrapped", line 46, in <module>
    from serigy import main
  File "/nix/store/fdflnm4gbwjkhm2xy3ql0khlrlz9jy1l-serigy-1.1/share/serigy/serigy/main.py", line 24, in <module>
    from .copy_alert_window import CopyAlertWindow
  File "/nix/store/fdflnm4gbwjkhm2xy3ql0khlrlz9jy1l-serigy-1.1/share/serigy/serigy/copy_alert_window.py", line 11, in <module>
    gi.require_versions({"Gtk": "4.0", "Adw": "1"})
  File "/nix/store/ilv42r00ync74la8si2kh6vd7rpwbdn5-python3.12-pygobject-3.50.0/lib/python3.12/site-packages/gi/__init__.py", line 145, in require_versions
    require_version(module_name, module_version)
  File "/nix/store/ilv42r00ync74la8si2kh6vd7rpwbdn5-python3.12-pygobject-3.50.0/lib/python3.12/site-packages/gi/__init__.py", line 122, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Adw not available
```
