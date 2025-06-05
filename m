From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spherogram: init at 2.2.1
Date: Thu, 05 Jun 2025 20:34:40 +0000
Message-ID: <414273.rc2130259635@nixpkgs.nixlore.dev>
In-Reply-To: <414273.rc2129329069@nixpkgs.nixlore.dev>
References: <414273@nixpkgs.nixlore.dev> <414273.rc2129329069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414273#discussion_r2130259635
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/knot-floer-homology/default.nix b/pkgs/development/python-modules/knot-floer-homology/default.nix

For some reason, the `cypari` test fails with the following error:
```
       > Traceback (most recent call last):
       >   File "<frozen runpy>", line 189, in _run_module_as_main
       >   File "<frozen runpy>", line 112, in _get_module_details
       >   File "/build/source/cypari/__init__.py", line 2, in <module>
       >     from cypari._pari import PariError, pari
       > ModuleNotFoundError: No module named 'cypari._pari'
```
The import tests work, though.
