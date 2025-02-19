From: "happenslol" <happenslol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vesktop
Date: Wed, 19 Feb 2025 10:24:20 +0000
Message-ID: <382379.c2668197640@nixpkgs.nixlore.dev>
In-Reply-To: <382379@nixpkgs.nixlore.dev>
References: <382379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382379#issuecomment-2668197640
X-GitHub-Login: happenslol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started hitting this issue outside of nix with just pnpm as well, and it seems this is an issue with [pnpm on ZFS](https://github.com/pnpm/pnpm/issues/5803#issuecomment-1782951790). Thanks for looking into this in any case!
