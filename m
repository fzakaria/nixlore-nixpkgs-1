From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Sun, 26 Apr 2026 02:19:56 +0000
Message-ID: <369997.c4321073768@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-4321073768
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, here's the copy-pastable workaround:
> 
>       (pkgs.lib.meta.setPrio 11 pkgs.python311)
>       (pkgs.lib.meta.setPrio 12 pkgs.python312)
>       (pkgs.lib.meta.setPrio 13 pkgs.python313)

This is just factually wrong, you are basically saying python 3.11 should have priority and masking the other two.
I already explained this a year and a half ago, maybe you should try reading the thread rather than dumping LLM slop here.
