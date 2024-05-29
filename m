From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: 2.18 -> 2.22
Date: Wed, 29 May 2024 12:38:20 +0000
Message-ID: <315262.c2137313489@nixpkgs.nixlore.dev>
In-Reply-To: <315262@nixpkgs.nixlore.dev>
References: <315262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315262#issuecomment-2137313489
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tested this version on my system without any issues,
> 
> one issue i noticed is when using `:e` in `nix repl` the screen of my editor (vim) is not correctly drawn when moving the cursor.

This is fixed in master: https://github.com/NixOS/nix/issues/10617
I cherry-picked the fix in 2.22 now as well.
