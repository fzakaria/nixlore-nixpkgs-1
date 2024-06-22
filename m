From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: catppuccin-cursors incorrect symlinks with home-manager
Date: Sat, 22 Jun 2024 16:07:52 +0000
Message-ID: <321781.c2184084813@nixpkgs.nixlore.dev>
In-Reply-To: <321781@nixpkgs.nixlore.dev>
References: <321781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321781#issuecomment-2184084813
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case it seems like your config should be updated?

```nix
home.pointerCursor.name = "catppuccin-mocha-dark-cursors";
```

same for `XCURSOR_THEME` and other usages if any
