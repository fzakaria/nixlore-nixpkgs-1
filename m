From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: Steam; Add XDG Background Portal
Date: Wed, 04 Jun 2025 14:22:09 +0000
Message-ID: <412212.c2940237680@nixpkgs.nixlore.dev>
In-Reply-To: <412212@nixpkgs.nixlore.dev>
References: <412212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412212#issuecomment-2940237680
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try if it works with:
```bash
NIXPKGS_ALLOW_UNFREE=1 nix \
  --extra-experimental-features "nix-command flakes" \
  run --impure \
  github:dtomvan/nixpkgs/6486c717cf62b2860821ca9136c2cf6a9023cdd2#steam
```
