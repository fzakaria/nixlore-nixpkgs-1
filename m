From: "JRR3" <JRR3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: scvelo
Date: Sun, 10 Dec 2023 23:10:00 +0000
Message-ID: <273434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273434
X-GitHub-Login: JRR3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Good evening, Nix community:

I hope you can help me or point me in the right direction regarding the following problem.

I am trying to build scvelo for python

https://pypi.org/project/scvelo/0.3.1/

I am using:
pkgsLink = builtins.fetchTarball {
url = "https://github.com/NixOS/nixpkgs/archive/refs/tags/23.05.tar.gz";
       };

I tried to build it on my own using pypi, but I get the following error:

> Requirement already satisfied: typing-extensions>=4.1.1 in /nix/store/yd2chfzz0bcw0xb7da0g1iy6izfbks0r-python3.10-typing-extensions-4.5.0/lib/python3.10/site-packages (from flax==0.6.5) (4.5.0)

ERROR: Could not find a version that satisfies the requirement orbax (from flax) (from versions: none)
       > ERROR: No matching distribution found for orbax
       >
       For full logs, run 'nix log /nix/store/qsxg6fsrzici8vrik6znn3fppwaphxxb-python3.10-flax-0.6.5.drv'.

-------------------------------------------------------------
It seems that flax is the problem. If you need further information, please let me know.

Thanks,

Javier

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273434
