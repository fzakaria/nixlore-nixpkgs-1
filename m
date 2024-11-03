From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Sun, 03 Nov 2024 16:45:27 +0000
Message-ID: <353086.c2453492168@nixpkgs.nixlore.dev>
In-Reply-To: <353086@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#issuecomment-2453492168
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. 

I couldn't run this because the git checkout or tarball extraction failed, maybe because of too little RAM. But there shouldn't be any packages this change depends on since `signal-export` is "end-user-software" and the sqlcipher is new.
