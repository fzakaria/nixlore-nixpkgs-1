From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tomlkit: 0.13.2 -> 0.13.3
Date: Tue, 17 Jun 2025 15:48:26 +0000
Message-ID: <414471.c2980904121@nixpkgs.nixlore.dev>
In-Reply-To: <414471@nixpkgs.nixlore.dev>
References: <414471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414471#issuecomment-2980904121
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this regressed the `pkgs.formats` tests.

```
nix-build pkgs/top-level/release.nix -A pkgs-lib-tests
```

https://github.com/NixOS/nixpkgs/pull/412425#issuecomment-2980861392
