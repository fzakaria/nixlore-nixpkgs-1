From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Wed, 02 Jul 2025 21:34:20 +0000
Message-ID: <419604.c3029386857@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3029386857
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @GaetanLepage what did you get now? hash again?
> 
> Yes, on my main system this time:
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/9dk86z2k04mj4i358ckg8izjfarvkzpg-opencode-0.1.176-node-modules.drv':
>          specified: sha256-d2ux5d8hSKEOOEI0dA2biWTg46uMLkEb9uXK1A+kspc=
>             got:    sha256-NRj6xzIV6OGNv46lKAoT5pIvQihIEq1t3oCtSKR9H/E=
> ```

I updated the hash. Though, this is kind of annoying 🙄 

Could that be because I'm crosscompiling? I'm working on `aarch64-darwin` and generating the hashes with `nix-build -A opencode --system x86_64-linux`.
