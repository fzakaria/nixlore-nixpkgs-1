From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sourcehut: nginx integration cannot find static files
Date: Wed, 28 May 2025 01:59:40 +0000
Message-ID: <411553.c2914652759@nixpkgs.nixlore.dev>
In-Reply-To: <411553@nixpkgs.nixlore.dev>
References: <411553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411553#issuecomment-2914652759
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the module is missing a fix for the following upstream breaking change from January 2025:

> ## Static web resources relocated
> 
> Static files used by the web frontend (e.g. CSS) have been moved to
> /usr/share/sourcehut/static, from their previous location at
> /usr/lib/python3.x.

https://lists.sr.ht/~sircmpwn/sr.ht-admins/%3C9b26df48-b9be-4239-8b58-7c169228aa20@bitfehler.net%3E
