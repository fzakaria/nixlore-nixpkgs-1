From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsite: 0-unstable-2025-06-08 -> 0-unstable-2025-06-11
Date: Fri, 20 Jun 2025 02:25:16 +0000
Message-ID: <417993.c2989621438@nixpkgs.nixlore.dev>
In-Reply-To: <417993@nixpkgs.nixlore.dev>
References: <417993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417993#issuecomment-2989621438
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not installed go so I get this error

```console
[nix-shell:~/.cache/nixpkgs-review/pr-417993-1]$ ./results/pkgsite-x86_64-linux/bin/pkgsite -open .
searching modules: listing modules in .: running go with ["list" "-m" "-json"]: exec: "go": executable file not found in $PATH:
```

After installing go package I could run. Although normally you would not run into this problem, I would suggest add `go` as buildInputs to avoid the error.
