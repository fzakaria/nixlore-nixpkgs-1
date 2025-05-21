From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Wed, 21 May 2025 06:02:45 +0000
Message-ID: <390150.c2896704701@nixpkgs.nixlore.dev>
In-Reply-To: <390150@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#issuecomment-2896704701
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol 

> The commit [d1446fd](https://github.com/NixOS/nixpkgs/commit/d1446fd04da79f5fcd9c8e955645acd73dd1b4a5) is incorrectly formatted. Please adjust.

Could you please give me a hint what I did wrong? To my understanding neither the formatting check in nixpkgs triggered, nor did I change the formatting of that line in the commit? I also have auto formatting with nixpkgs format set in my editor, so I'm surprised I missed this?

Update: Well, duh... its shell code so of course the nix formatter will not do anything. Still, what is the code supposed to look like? Should the full call be on a single line if not longer than 72 chars?
