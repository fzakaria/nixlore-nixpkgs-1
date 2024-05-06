From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: carburetor
Date: Mon, 06 May 2024 20:19:28 +0000
Message-ID: <308739.c2096835859@nixpkgs.nixlore.dev>
In-Reply-To: <308739@nixpkgs.nixlore.dev>
References: <308739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308739#issuecomment-2096835859
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a stab at this. It depends on a cli app called `tractor` that's not in the nixpkgs as well.
It's not complete yet. I'll send a draft PR.

have you used it on another distro?

I get this error while running it:
```
Traceback (most recent call last):
  File "/nix/store/fs3k5s2f2nryipy4d6vgn7qwlijj8l37-carburetor-4.5.1/bin/.carburetor-wrapped", line 6, in <module>
    from carburetor.carburetor import main
  File "/nix/store/fs3k5s2f2nryipy4d6vgn7qwlijj8l37-carburetor-4.5.1/lib/python3.11/site-packages/carburetor/carburetor.py", line 13, in <module>
    gi.require_versions({"Adw": "1", "Gtk": "4.0"})
  File "/nix/store/40cddha2iiqzbqd6dpal3rlrgvb4p0yc-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/__init__.py", line 145, in require_versions
    require_version(module_name, module_version)
  File "/nix/store/40cddha2iiqzbqd6dpal3rlrgvb4p0yc-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/__init__.py", line 122, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Adw not available
```
