From: "stefan-matic" <stefan-matic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: viber: missing shared library libxml2
Date: Wed, 02 Jul 2025 10:20:07 +0000
Message-ID: <421440.c3027299179@nixpkgs.nixlore.dev>
In-Reply-To: <421440@nixpkgs.nixlore.dev>
References: <421440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421440#issuecomment-3027299179
X-GitHub-Login: stefan-matic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@alyssais](https://github.com/alyssais) libxml2 defo needs version-specific vulnerability set (like suggested in [#421204](https://github.com/NixOS/nixpkgs/pull/421204)), this AI slop is getting out of hand
> 
> OP, beware that libxml2-2.13 is vulnerable, do not use it

Thank you for letting me know



> (Also why adding a library to `home.packages`? It's not gonna be used from there + you already wrapped the program with it)

good catch, didn't see it, as I said AI slop :)




> We can work around this in Nixpkgs, but please also report it to viber. It won't just be Nixpkgs that's providing a newer libxml2.

I'll open up a ticket with them and report back if they answer
