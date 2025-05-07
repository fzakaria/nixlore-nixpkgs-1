From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: aarch64 use system allocator
Date: Wed, 07 May 2025 16:58:48 +0000
Message-ID: <404597.c2859351912@nixpkgs.nixlore.dev>
In-Reply-To: <404597@nixpkgs.nixlore.dev>
References: <404597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404597#issuecomment-2859351912
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> cargoBuildHook flags: -j 8 --target aarch64-unknown-linux-gnu --offline --profile release --features=use-system-allocator
> error: the package 'servoshell' does not contain this feature: use-system-allocator
> help: package with the missing feature: servo_allocator
```
