From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cmakeMinimal
Date: Sun, 14 Apr 2024 14:23:36 +0000
Message-ID: <304011.c2054078259@nixpkgs.nixlore.dev>
In-Reply-To: <304011@nixpkgs.nixlore.dev>
References: <304011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304011#issuecomment-2054078259
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not related to neovim at all, as visible from the error:
```
       For full logs, run 'nix-store -l /nix/store/3i56mpxvwv6cff5gh0dw5g4gj34glvkj-cmake-minimal-3.27.7.drv'
```

I'd strongly not recommend disabling substitution unless you really want to rebuild the world
