From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.craft-application: 4.10.0 -> 5.3.0
Date: Fri, 23 May 2025 08:21:14 +0000
Message-ID: <403264.c2903668034@nixpkgs.nixlore.dev>
In-Reply-To: <403264@nixpkgs.nixlore.dev>
References: <403264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403264#issuecomment-2903668034
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403264`
Commit: `e90eadb0ae3ec1e4064ce4dc9dcf4bd2a9160537`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- charmcraft
- charmcraft.dist

  :white_check_mark: 20 packages built:

- python312Packages.craft-application
- python312Packages.craft-application.dist
- python312Packages.craft-parts
- python312Packages.craft-parts.dist
- python312Packages.craft-providers
- python312Packages.craft-providers.dist
- python312Packages.logassert
- python312Packages.logassert.dist
- python313Packages.craft-application
- python313Packages.craft-application.dist
- python313Packages.craft-parts
- python313Packages.craft-parts.dist
- python313Packages.craft-providers
- python313Packages.craft-providers.dist
- python313Packages.logassert
- python313Packages.logassert.dist
- rockcraft
- rockcraft.dist
- snapcraft
- snapcraft.dist

---

Error logs: `x86_64-linux`

charmcraft
<pre>  File "/nix/store/hwmzgi2sy0kpji6ncyq57rdr3xlsspds-python3.12-craft-application-5.2.0/lib/python3.12/site-packages/craft_application/git/__init__.py", line 27, in <module>
    from ._git_repo import (
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "/nix/store/flh9b1l4y7zmmrik73gcmksvp7win5q2-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/assertion/rewrite.py", line 185, in exec_module
    exec(co, module.__dict__)
  File "/nix/store/hwmzgi2sy0kpji6ncyq57rdr3xlsspds-python3.12-craft-application-5.2.0/lib/python3.12/site-packages/craft_application/git/_git_repo.py", line 45, in <module>
    import pygit2  # type: ignore[import-untyped]
    ^^^^^^^^^^^^^
  File "/nix/store/vhs5kpk3bwhz5b3p9mmbj2202mxjd7xp-python3.12-pygit2-1.17.0/lib/python3.12/site-packages/pygit2/__init__.py", line 225, in <module>
    settings = Settings()
               ^^^^^^^^^^
  File "/nix/store/vhs5kpk3bwhz5b3p9mmbj2202mxjd7xp-python3.12-pygit2-1.17.0/lib/python3.12/site-packages/pygit2/settings.py", line 56, in __init__
    self._initialize_tls_certificate_locations()
  File "/nix/store/vhs5kpk3bwhz5b3p9mmbj2202mxjd7xp-python3.12-pygit2-1.17.0/lib/python3.12/site-packages/pygit2/settings.py", line 62, in _initialize_tls_certificate_locations
    self.set_ssl_cert_locations(
  File "/nix/store/vhs5kpk3bwhz5b3p9mmbj2202mxjd7xp-python3.12-pygit2-1.17.0/lib/python3.12/site-packages/pygit2/settings.py", line 191, in set_ssl_cert_locations
    option(Option.SET_SSL_CERT_LOCATIONS, cert_file, cert_dir)
_pygit2.GitError: OpenSSL error: failed to load certificates: error:00000000:lib(0)::reason(0)</pre>
