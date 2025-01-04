From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piston-cli: 1.4.3 -> 1.5.0
Date: Sat, 04 Jan 2025 09:29:40 +0000
Message-ID: <370707.c2570957120@nixpkgs.nixlore.dev>
In-Reply-To: <370707@nixpkgs.nixlore.dev>
References: <370707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370707#issuecomment-2570957120
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with requests-cache added to pythonRelaxDeps, I get an error
```
Traceback (most recent call last):
  File "/nix/store/i70vphsz9j01qnnq2xk96n65cbgj3l4x-piston-cli-1.5.0/bin/.piston-wrapped", line 6, in <module>
    from piston import main
ImportError: cannot import name 'main' from 'piston' (/nix/store/i70vphsz9j01qnnq2xk96n65cbgj3l4x-piston-cli-1.5.0/lib/python3.12/site-packages/piston/__init__.py)
```
