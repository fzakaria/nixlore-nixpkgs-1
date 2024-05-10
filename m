From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undocker: 1.0.4 -> 1.2.2
Date: Fri, 10 May 2024 14:44:45 +0000
Message-ID: <310567.c2104738456@nixpkgs.nixlore.dev>
In-Reply-To: <310567@nixpkgs.nixlore.dev>
References: <310567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310567#issuecomment-2104738456
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think either of these approaches would be fine. It's not strictly necessary IMO, though.

Thank you, this is awesome. I copy-pasted your derivation and just put it here with a slight adjustment -- I added an explicit `make undocker` Makefile target.

I remain curious on why it needs `VSN=<...>` and why it can't pick it up from git, just like it does with sha1. But that's for another time.
