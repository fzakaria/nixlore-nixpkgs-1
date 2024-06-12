From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 2.11.0 -> 2.12.2
Date: Wed, 12 Jun 2024 07:48:34 +0000
Message-ID: <317796.c2162338808@nixpkgs.nixlore.dev>
In-Reply-To: <317796@nixpkgs.nixlore.dev>
References: <317796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317796#issuecomment-2162338808
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAILED: 65-libwacom.hwdb 
/nix/store/38rvh94i1pchdf2aj7far27q8mj5h3pk-meson-1.4.0/bin/meson --internal exe --capture 65-libwacom.hwdb -- /nix/store/h0acdwisihd9kg7adymqmyrnbwb8bmyj-python3-3.11.9/bin/python3 libwacom-update-db --buildsystem-mode /build/source/data
--- stderr ---
Failed to process match virt:045e:0020 in /build/source/data/surface-book2-15.tablet
Traceback (most recent call last):
  File "/build/source/build/libwacom-update-db", line 218, in <module>
    db = TabletDatabase(ns.path)
         ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/build/libwacom-update-db", line 119, in __init__
    self.tablets = sorted(self._load(path))
                   ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/build/libwacom-update-db", line 137, in _load
    raise e
  File "/build/source/build/libwacom-update-db", line 134, in _load
    bus, vid, pid, *_ = match.split("|")
    ^^^^^^^^^^^^^^^^^
ValueError: not enough values to unpack (expected at least 3, got 1)
```
