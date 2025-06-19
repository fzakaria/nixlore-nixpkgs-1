From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.1.0.2 -> 2.1.0.5
Date: Thu, 19 Jun 2025 14:09:26 +0000
Message-ID: <412906.c2988239776@nixpkgs.nixlore.dev>
In-Reply-To: <412906@nixpkgs.nixlore.dev>
References: <412906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412906#issuecomment-2988239776
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

trying https://updates.duplicati.com/stable/duplicati-2.1.0.5_stable_2025-03-04-linux-x64-cli.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 74.1M  100 74.1M    0     0  10.3M      0  0:00:07  0:00:07 --:--:--  9.8M
unpacking source archive /build/duplicati-2.1.0.5_stable_2025-03-04-linux-x64-cli.zip
error: hash mismatch in fixed-output derivation '/nix/store/w907q1dzi849h9lim8i7q797198hi9hd-source.drv':
         specified: sha256-uxDjAO4+F4AObGD/y25VBo2SvfmzyEA1lsmoApxl9j0=
            got:    sha256-1QspF/A3hOtqd8bVbSqClJIHUN9gBrd18J5qvZJLkQE=
error: 1 dependencies of derivation '/nix/store/2qi1wjfc0b0mfg5aaa8i28zwh284pdqq-duplicati-2.1.0.5.drv' failed to build
```
