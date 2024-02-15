From: "ecklf" <ecklf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plow: init at 1.3.1
Date: Thu, 15 Feb 2024 22:11:28 +0000
Message-ID: <288643.c1947421776@nixpkgs.nixlore.dev>
In-Reply-To: <288643@nixpkgs.nixlore.dev>
References: <288643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288643#issuecomment-1947421776
X-GitHub-Login: ecklf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi !
> 
> Thanks for your contribution.
> 
> Looks like there's a hash mismatch...
> 
> ```
> go: downloading github.com/klauspost/compress v1.15.0
> go: downloading github.com/valyala/bytebufferpool v1.0.0
> go: downloading golang.org/x/text v0.3.7
> Running phase: installPhase
> error: hash mismatch in fixed-output derivation '/nix/store/bp0jfjfk235qgbvjz6s2hcxfa5z1gxw2-plow-1.3.1-go-modules.drv':
>          specified: sha256-oM0Ko8f4eyC8lRbX16/OiU26nLHcsfhTSNn4x2vyJUo=
>             got:    sha256-t2lBPyCn8bu9hLsWmaCGir9egbX0mQR+8kB0RfY7nHE=
> error: 1 dependencies of derivation '/nix/store/h9z17zqwwdv9g1dpnajfwlgf8dx8qd2r-plow-1.3.1.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/mmh7nfs4pq7qj5r1q580cv70qjbdk399-plow-1.3.1-test-version.drv' failed to build
> error: build of '/nix/store/h9z17zqwwdv9g1dpnajfwlgf8dx8qd2r-plow-1.3.1.drv', '/nix/store/mmh7nfs4pq7qj5r1q580cv70qjbdk399-plow-1.3.1-test-version.drv' failed 
> ```

Fixed, thank you!
