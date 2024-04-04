From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangerine: init at 2024-04-05
Date: Thu, 04 Apr 2024 23:28:52 +0000
Message-ID: <301672.c2038443572@nixpkgs.nixlore.dev>
In-Reply-To: <301672@nixpkgs.nixlore.dev>
References: <301672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301672#issuecomment-2038443572
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @Aeva 
If you're trying this out, you may need the gl environment and run it like:
```
NIXPKGS_ALLOW_UNFREE=1 nix run --override-input nixpkgs nixpkgs --impure github:guibou/nixGL#nixGLIntel -- path/to/tangerine
```
Or one of the other drivers instead of intel - see https://github.com/nix-community/nixGL
