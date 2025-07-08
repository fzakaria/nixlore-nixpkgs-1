From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hostname-debian: set main program and use in more places
Date: Tue, 08 Jul 2025 15:45:06 +0000
Message-ID: <422282.c3049458453@nixpkgs.nixlore.dev>
In-Reply-To: <422282@nixpkgs.nixlore.dev>
References: <422282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422282#issuecomment-3049458453
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, this "broke" (now refuses to evaluate) `wl-copy` on darwin:
```
 error: Package ‘hostname-debian-3.25’ in /home/gaetan/nix/nixpkgs/pkgs/by-name/ho/hostname-debian/package.nix:30 is not available on the requested hostPlatform
```

Obviously, it was probably not expected for `wl-copy` to build at all on darwin.
