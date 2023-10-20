From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libunwind to Heroic and Steam FHS envs
Date: Fri, 20 Oct 2023 02:15:47 +0000
Message-ID: <262184.c1771968313@nixpkgs.nixlore.dev>
In-Reply-To: <262184@nixpkgs.nixlore.dev>
References: <262184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262184#issuecomment-1771968313
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` produces an error for `steam-run`, but I can build it with `nix-build -A steam-run`, and it runs just fine.
```
error: build log of '/nix/store/4v2xr2k4k5wzlrzf3mn1sn7d9ld8g6w3-steam-run.drv^*' is not available
```
