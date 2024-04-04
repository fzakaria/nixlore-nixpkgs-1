From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xonsh no longer start
Date: Thu, 04 Apr 2024 22:49:28 +0000
Message-ID: <301444.c2038403011@nixpkgs.nixlore.dev>
In-Reply-To: <301444@nixpkgs.nixlore.dev>
References: <301444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301444#issuecomment-2038403011
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May not be the same issue, but this doesn't work either:
```bash
❯ nix-shell -p 'python3.withPackages (p: with p; [ xonsh ])'
❯ python
Python 3.11.8 (main, Feb  6 2024, 21:21:21) [GCC 13.2.0] on linux
>>> import xonsh
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'xonsh'
```
