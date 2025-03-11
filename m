From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamrip: 2.0.5 -> 2.1.0
Date: Tue, 11 Mar 2025 09:08:00 +0000
Message-ID: <388759.c2713245982@nixpkgs.nixlore.dev>
In-Reply-To: <388759@nixpkgs.nixlore.dev>
References: <388759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388759#issuecomment-2713245982
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-388759-7]$ results/streamrip-x86_64-linux/bin/rip
Traceback (most recent call last):
  File "/nix/store/s7ww8gqiy1xw38dxhfxgxipiakm6p01m-streamrip-2.1.0/bin/.rip-wrapped", line 6, in <module>
    from streamrip.rip import rip
  File "/nix/store/dr24lpwxfjbbsq4j4xbx1g9jm4mxn6pi-streamrip-2.1.0/lib/python3.12/site-packages/streamrip/__init__.py", line 1, in <module>
    from . import converter, db, exceptions, media, metadata
  File "/nix/store/dr24lpwxfjbbsq4j4xbx1g9jm4mxn6pi-streamrip-2.1.0/lib/python3.12/site-packages/streamrip/media/__init__.py", line 1, in <module>
    from .album import Album, PendingAlbum
  File "/nix/store/dr24lpwxfjbbsq4j4xbx1g9jm4mxn6pi-streamrip-2.1.0/lib/python3.12/site-packages/streamrip/media/album.py", line 7, in <module>
    from ..client import Client
  File "/nix/store/dr24lpwxfjbbsq4j4xbx1g9jm4mxn6pi-streamrip-2.1.0/lib/python3.12/site-packages/streamrip/client/__init__.py", line 1, in <module>
    from .client import Client
  File "/nix/store/dr24lpwxfjbbsq4j4xbx1g9jm4mxn6pi-streamrip-2.1.0/lib/python3.12/site-packages/streamrip/client/client.py", line 11, in <module>
    from .downloadable import Downloadable
  File "/nix/store/dr24lpwxfjbbsq4j4xbx1g9jm4mxn6pi-streamrip-2.1.0/lib/python3.12/site-packages/streamrip/client/downloadable.py", line 21, in <module>
    from Cryptodome.Cipher import AES, Blowfish
  File "/nix/store/991322il5g66h8w4ydvd3yjjcsq54y4p-python3.12-pycryptodomex-3.21.0/lib/python3.12/site-packages/Cryptodome/Cipher/__init__.py", line 27, in <module>
    from Cryptodome.Cipher._mode_ecb import _create_ecb_cipher
  File "/nix/store/991322il5g66h8w4ydvd3yjjcsq54y4p-python3.12-pycryptodomex-3.21.0/lib/python3.12/site-packages/Cryptodome/Cipher/_mode_ecb.py", line 35, in <module>
    raw_ecb_lib = load_pycryptodome_raw_lib("Cryptodome.Cipher._raw_ecb", """
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/991322il5g66h8w4ydvd3yjjcsq54y4p-python3.12-pycryptodomex-3.21.0/lib/python3.12/site-packages/Cryptodome/Util/_raw_api.py", line 315, in load_pycryptodome_raw_lib
    raise OSError("Cannot load native module '%s': %s" % (name, ", ".join(attempts)))
OSError: Cannot load native module 'Cryptodome.Cipher._raw_ecb': Not found '_raw_ecb.cpython-312-x86_64-linux-gnu.so', Cannot load '_raw_ecb.abi3.so': cannot load library '/nix/store/991322il5g66h8w4ydvd3yjjcsq54y4p-python3.12-pycryptodomex-3.21.0/lib/python3.12/site-packages/Cryptodome/Util/../Cipher/_raw_ecb.abi3.so': /nix/store/991322il5g66h8w4ydvd3yjjcsq54y4p-python3.12-pycryptodomex-3.21.0/lib/python3.12/site-packages/Cryptodome/Util/../Cipher/_raw_ecb.abi3.so: invalid ELF header.  Additionally, ctypes.util.find_library() did not manage to locate a library called '/nix/store/991322il5g66h8w4ydvd3yjjcsq54y4p-python3.12-pycryptodomex-3.21.0/lib/python3.12/site-packages/Cryptodome/Util/../Cipher/_raw_ecb.abi3.so', Not found '_raw_ecb.so'
```
