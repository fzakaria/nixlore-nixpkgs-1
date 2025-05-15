From: "andrioli" <andrioli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zeronsd: acl permissions, missing mask
Date: Thu, 15 May 2025 22:12:50 +0000
Message-ID: <402359.c2885166164@nixpkgs.nixlore.dev>
In-Reply-To: <402359@nixpkgs.nixlore.dev>
References: <402359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402359#issuecomment-2885166164
X-GitHub-Login: andrioli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ferrine 

I was also facing this service start up issue: `Error: Permission denied (os error 13)` after initial installation. I struggled to figure out the cause for a while. Eventually, I noticed that if I run `nixos-rebuild` after the initial installation seems to resolve it.

Not sure why that does the trick, but it worked for me!
