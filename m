From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: 0.22 -> 0.23
Date: Sat, 03 May 2025 18:13:37 +0000
Message-ID: <403962.c2848742833@nixpkgs.nixlore.dev>
In-Reply-To: <403962@nixpkgs.nixlore.dev>
References: <403962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403962#issuecomment-2848742833
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried reviewing with `nixpkgs-review` on darwin but ran into this?

```
error: a 'x86_64-linux' with features {} is required to build '/nix/store/05q48dcd4lgk4vh7wyk330gr2fr082i2-bootstrap-tools.drv', but I am a 'aarch64-darwin' with features {apple-virt, benchmark, big-parallel, nixos-test}
```
