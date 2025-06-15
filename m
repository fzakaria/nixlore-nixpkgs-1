From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod, linux_xanmod_latest: add update script
Date: Sun, 15 Jun 2025 09:16:14 +0000
Message-ID: <401636.c2973610417@nixpkgs.nixlore.dev>
In-Reply-To: <401636@nixpkgs.nixlore.dev>
References: <401636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401636#issuecomment-2973610417
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/412568 has been merged, this can now be tested with:

```shellSession
nix-shell maintainers/scripts/update.nix --argstr package linux_xanmod
```
