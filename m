From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: 4.1.1 -> 4.3.1
Date: Wed, 17 Jan 2024 09:47:52 +0000
Message-ID: <281381.c1895450795@nixpkgs.nixlore.dev>
In-Reply-To: <281381@nixpkgs.nixlore.dev>
References: <281381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281381#issuecomment-1895450795
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
python3 build.py --modules
Traceback (most recent call last):
  File "/build/source/build.py", line 13, in <module>
    from setuptools import sandbox
ModuleNotFoundError: No module named 'setuptools'
make: *** [Makefile:88: modules] Error 1
```
