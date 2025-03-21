From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: show system name in stateVersion warning
Date: Fri, 21 Mar 2025 11:58:10 +0000
Message-ID: <391388.c2743163893@nixpkgs.nixlore.dev>
In-Reply-To: <391388@nixpkgs.nixlore.dev>
References: <391388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391388#issuecomment-2743163893
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this on my own setup and it works:
```log
evaluation warning: system.stateVersion is not set for config 'lilim', defaulting to 24.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
```
I wonder if there's anything else we could print to more clearly indicate which config caused this.
