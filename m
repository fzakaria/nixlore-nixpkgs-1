From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solaar: 1.1.13 -> 1.1.14
Date: Thu, 02 Jan 2025 03:53:10 +0000
Message-ID: <369981.r2527001220@nixpkgs.nixlore.dev>
In-Reply-To: <369981@nixpkgs.nixlore.dev>
References: <369981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369981#pullrequestreview-2527001220
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
$ ./results/solaar-x86_64-linux/bin/solaar
Traceback (most recent call last):
  File "/nix/store/b6ljnmw8j70bv0rhg37hpb9n19z7irvi-solaar-1.1.14/bin/.solaar-wrapped", line 54, in <module>
    import solaar.gtk
  File "/nix/store/b6ljnmw8j70bv0rhg37hpb9n19z7irvi-solaar-1.1.14/lib/python3.12/site-packages/solaar/gtk.py", line 34, in <module>
    from solaar import cli
  File "/nix/store/b6ljnmw8j70bv0rhg37hpb9n19z7irvi-solaar-1.1.14/lib/python3.12/site-packages/solaar/cli/__init__.py", line 26, in <module>
    from logitech_receiver import device
  File "/nix/store/b6ljnmw8j70bv0rhg37hpb9n19z7irvi-solaar-1.1.14/lib/python3.12/site-packages/logitech_receiver/device.py", line 35, in <module>
    from . import hidpp10
  File "/nix/store/b6ljnmw8j70bv0rhg37hpb9n19z7irvi-solaar-1.1.14/lib/python3.12/site-packages/logitech_receiver/hidpp10.py", line 22, in <module>
    from typing_extensions import Protocol
ModuleNotFoundError: No module named 'typing_extensions'
```
Seems to be missing dependency?
