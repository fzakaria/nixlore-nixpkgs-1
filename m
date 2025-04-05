From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Sat, 05 Apr 2025 15:45:02 +0000
Message-ID: <323382.c2780865080@nixpkgs.nixlore.dev>
In-Reply-To: <323382@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#issuecomment-2780865080
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.
Is there anything needed for this to get merged?

The current version (5.5.1) doesn't run.
Although it works by adding the missing dependency on a shell: `nix-shell -p kcc python3Packages.distutils`

  5.5.1 crash log:
```
Traceback (most recent call last):
  File "/nix/store/5kzl31yvagrbljvqxbqy1ywbqcs8a9f5-kcc-5.5.1/bin/.kcc-wrapped", line 6, in <module>
    from kindlecomicconverter.startup import start
  File "/nix/store/5kzl31yvagrbljvqxbqy1ywbqcs8a9f5-kcc-5.5.1/lib/python3.12/site-packages/kindlecomicconverter/startup.py", line 24, in <module>
    from .shared import dependencyCheck
  File "/nix/store/5kzl31yvagrbljvqxbqy1ywbqcs8a9f5-kcc-5.5.1/lib/python3.12/site-packages/kindlecomicconverter/shared.py", line 24, in <module>
    from distutils.version import StrictVersion
ModuleNotFoundError: No module named 'distutils'
```
