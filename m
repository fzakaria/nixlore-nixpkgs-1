From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jinjax: init at 0.48
Date: Sun, 23 Feb 2025 04:10:08 +0000
Message-ID: <384432.c2676552791@nixpkgs.nixlore.dev>
In-Reply-To: <384432@nixpkgs.nixlore.dev>
References: <384432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384432#issuecomment-2676552791
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
       > _____________________ ERROR collecting src/jinjax/utils.py _____________________
       > import file mismatch:
       > imported module 'jinjax.utils' has this __file__ attribute:
       >   /nix/store/m54jvscasryawqnr9xc5v4r2whhwzyk5-python3.12-jinjax-0.48/lib/python3.12/site-packages/jinjax/utils.py
       > which is not the same as the test file we want to collect:
       >   /private/tmp/nix-build-python3.12-jinjax-0.48.drv-0/source/src/jinjax/utils.py
       > HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
       > =========================== short test summary info ============================
       > ERROR benchmark/benchmark.py
       > ERROR benchmark/profile.py
       > ERROR docs/docs.py
       > ERROR src/jinjax/catalog.py
       > ERROR src/jinjax/component.py
       > ERROR src/jinjax/exceptions.py
       > ERROR src/jinjax/html_attrs.py
       > ERROR src/jinjax/jinjax.py
       > ERROR src/jinjax/middleware.py
       > ERROR src/jinjax/utils.py
```
I already know I'll get a question about pytest hook. Anyone have any ideas?
