From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312.tensorflow: remove distutils
Date: Sun, 07 Jul 2024 21:06:26 +0000
Message-ID: <325224.c2212577075@nixpkgs.nixlore.dev>
In-Reply-To: <325224@nixpkgs.nixlore.dev>
References: <325224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325224#issuecomment-2212577075
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the patch does not apply:
```
Running phase: installCheckPhase
Traceback (most recent call last):
  File "<stdin>", line 2, in <module>
  File "/build/tensorflow-2.13.0-python/tensorflow/__init__.py", line 29, in <module>
    import distutils as _distutils
ModuleNotFoundError: No module named 'distutils'
```
