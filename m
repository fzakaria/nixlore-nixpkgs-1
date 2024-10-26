From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts-cjk-serif-static: init at Serif2.003
Date: Sat, 26 Oct 2024 16:50:27 +0000
Message-ID: <351316.c2439653163@nixpkgs.nixlore.dev>
In-Reply-To: <351316@nixpkgs.nixlore.dev>
References: <351316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351316#issuecomment-2439653163
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you could add the alias to `pkgs/toplevel/all-packages.nix`, something like:

```nix
noto-fonts-cjk-serif-static  = callPackage ../by-name/no/noto-fonts-cjk-serif/package.nix { static = true; };
```
