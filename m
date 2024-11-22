From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Fri, 22 Nov 2024 00:06:05 +0000
Message-ID: <349714.c2492601200@nixpkgs.nixlore.dev>
In-Reply-To: <349714@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#issuecomment-2492601200
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin with
```
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "/private/tmp/nix-build-nagstamon-3.16.2.drv-0/source/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 162, in <module>
    bdist_rpm=bdist_rpm_options)
              ^^^^^^^^^^^^^^^^^
NameError: name 'bdist_rpm_options' is not defined. Did you mean: 'bdist_mac_options'?
```
