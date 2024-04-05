From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Fri, 05 Apr 2024 22:49:37 +0000
Message-ID: <294933.r1984320731@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#pullrequestreview-1984320731
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The hash doesn't seem to match:
 ```
 error: hash mismatch in fixed-output derivation '/nix/store/wgrbgg0lnagdrqaqk6368wd4imrxkhpd-apache-arrow-15.0.1.tar.gz.drv':
         specified: sha256-TrDaUOwHG68V/BY8tIBYkx4AbxyGLI3vDhgP0H1TECE=
            got:    sha256-Vdtj7Z/WkXt6v+XUGGyfUyy+SKpT9AQNV+fCmtcLzvo=
```
Has the tarball changed?
