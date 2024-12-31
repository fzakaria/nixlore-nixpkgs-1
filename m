From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exhibit: 1.2.0 -> 1.4.1
Date: Tue, 31 Dec 2024 20:41:02 +0000
Message-ID: <369684.c2566702534@nixpkgs.nixlore.dev>
In-Reply-To: <369684@nixpkgs.nixlore.dev>
References: <369684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369684#issuecomment-2566702534
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds fine now but still seems to miss some dependency.
When executing I get:
```sh
Traceback (most recent call last):
  File "/nix/store/l122xj8im5zgxjcdw21ifb67n3f0ljav-exhibit-1.4.1/bin/.exhibit-wrapped", line 46, in <module>
    from exhibit import main
  File "/nix/store/l122xj8im5zgxjcdw21ifb67n3f0ljav-exhibit-1.4.1/share/exhibit/exhibit/main.py", line 26, in <module>
    from .window import Viewer3dWindow
  File "/nix/store/l122xj8im5zgxjcdw21ifb67n3f0ljav-exhibit-1.4.1/share/exhibit/exhibit/window.py", line 29, in <module>
    from wand.image import Image
ModuleNotFoundError: No module named 'wand'
```
