From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-startupitem: add `prependExtraArgs` and `appendExtraArgs`
Date: Tue, 07 May 2024 18:19:02 +0000
Message-ID: <284161.c2099039168@nixpkgs.nixlore.dev>
In-Reply-To: <284161@nixpkgs.nixlore.dev>
References: <284161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284161#issuecomment-2099039168
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example for testing via `nix repl`:
```nix
:b pkgs.makeAutostartItem { name = "signal-desktop"; package = pkgs.signal-desktop; extraArgsStart = ["--start" "--two"]; extraArgsEnd = ["--end"]; }
```
