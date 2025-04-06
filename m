From: "Anhsirkz" <Anhsirkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug Report: Freetube Not Available on aarch64-apple-darwin
Date: Sun, 06 Apr 2025 19:43:03 +0000
Message-ID: <389434.c2781607198@nixpkgs.nixlore.dev>
In-Reply-To: <389434@nixpkgs.nixlore.dev>
References: <389434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389434#issuecomment-2781607198
X-GitHub-Login: Anhsirkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Temporary Override" does not work out for me.
Are there any solutions to this?

```zsh
export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
nix build nixpkgs#freetube --impure
error: builder for '/nix/store/...-freetube-0.23.3.drv' failed with exit code 1;
...
```
