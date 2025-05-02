From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.hieroglyph: fix build failure
Date: Fri, 02 May 2025 18:19:35 +0000
Message-ID: <403481.c2847827393@nixpkgs.nixlore.dev>
In-Reply-To: <403481@nixpkgs.nixlore.dev>
References: <403481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403481#issuecomment-2847827393
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-403481-2]$ make slides
Running Sphinx v8.2.3
loading translations [en]... done
making output directory... done


Versions
========

* Platform:         linux; (Linux-6.14.3-x86_64-with-glibc2.40)
* Python version:   3.12.9 (CPython)
* Sphinx version:   8.2.3
* Docutils version: 0.21.2
* Jinja2 version:   3.1.6
* Pygments version: 2.19.1

Last Messages
=============

None.

Loaded Extensions
=================

None.

Traceback
=========

      File "/nix/store/wka0rr70xd4bnxnc0sdb04hyi7lrlggv-python3.13-hieroglyph-2.1.0/lib/python3.13/site-packages/hieroglyph/builder.py", line 68, in apply_theme
        theme_factory.load_additional_themes(self.get_builtin_theme_dirs() + self.config.slide_theme_path)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    AttributeError: 'HTMLThemeFactory' object has no attribute 'load_additional_themes'. Did you mean: '_load_additional_themes'?
```
Tried to use `hieroglyph-quickstart` followed by `make slides` (as the README instructs)
Sorry to bother you :sweat_smile:
