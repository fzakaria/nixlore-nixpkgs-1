From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add withSsh flag and defaultEditor parameter
Date: Wed, 03 Jul 2024 17:55:20 +0000
Message-ID: <322600.c2206901632@nixpkgs.nixlore.dev>
In-Reply-To: <322600@nixpkgs.nixlore.dev>
References: <322600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322600#issuecomment-2206901632
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, not sure how to fix the current error. Maybe we just mark x86_64-darwin broken for now?

```nix
meta.broken = stdenv.isx86_64 && stdenv.isDarwin;
```
