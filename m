From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 6.1.3 -> 6.2.1
Date: Sat, 16 Nov 2024 08:32:16 +0000
Message-ID: <354429.c2480478762@nixpkgs.nixlore.dev>
In-Reply-To: <354429@nixpkgs.nixlore.dev>
References: <354429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354429#issuecomment-2480478762
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good, thank you! Some things in 6.2 seem like they might be mildly breaking changes – do you think this is suitable for backport to 24.11?

Thanks for the review!

I don't know, but my gut feeling is that blocking the import of modules can throw a wrench into some hacked-together modified setups with custom code.
