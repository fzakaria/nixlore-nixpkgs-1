From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 14 Feb 2025 18:42:19 +0000
Message-ID: <360151.c2660028280@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2660028280
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should make one more change so androidenv.androidPkgs works:
> 
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/default.nix#L32
> 
> Either those includeNdk/includeEmulator/includeSystemImages defaults should all be `system == "x86_64-linux" || system == "aarch64-darwin"` or we need to add an "if-supported" default there which is a little more aware of how the repo works. Maybe I'll try the latter approach in the next day or two.
> 
> Edit: We should also check it on the Darwin community builder and fix the tests.

I pushed https://github.com/NixOS/nixpkgs/pull/360151/commits/1bdb5e036a23f78f77d9d29913c450d9fcad8fd5, so let me know if I addressed these concerns correctly!
