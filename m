From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing extra tools for Ark in Plasma 6
Date: Sun, 18 May 2025 14:49:06 +0000
Message-ID: <311240.c2889032495@nixpkgs.nixlore.dev>
In-Reply-To: <311240@nixpkgs.nixlore.dev>
References: <311240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311240#issuecomment-2889032495
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Ark checks whether either the `unar` or `unrar` program (maybe also others) is available in its path.

By adding either package for my user, Ark is able to open .rar files on my system.
