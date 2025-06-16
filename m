From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snapcraft: 8.9.2 -> 8.9.4
Date: Mon, 16 Jun 2025 10:10:10 +0000
Message-ID: <416454.c2975937072@nixpkgs.nixlore.dev>
In-Reply-To: <416454@nixpkgs.nixlore.dev>
References: <416454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416454#issuecomment-2975937072
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still running, but I already got this:

```
       > substituteStream() in derivation python3.12-craft-application-4.10.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'tests/conftest.py')
       > substituteStream() in derivation python3.12-craft-application-4.10.0: WARNING: pattern include_lsb=False\,\ include_uname=False\,\ include_oslevel=False doesn't match anything in file 'tests/conftest.py'
       > Disabled tests path glob "tests/unit/services/test_project.py" does not match any paths. Aborting
       For full logs, run:
         nix log /nix/store/zc6cqbbi0pvn6bx1p3r619kh06q0lmah-python3.12-craft-application-4.10.0.drv
```
