From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: intel-undervolt
Date: Sun, 07 Apr 2024 13:17:26 +0000
Message-ID: <301938.c2041469188@nixpkgs.nixlore.dev>
In-Reply-To: <301938@nixpkgs.nixlore.dev>
References: <301938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301938#issuecomment-2041469188
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or you can just use substitureinplace if its just a couple pf replacements. Whichever you find the most useful, that or a patch.

But I should patch the source files to point to /home/{whoami}/.config/intel-undergolt so it not directly pointing to the nix store?

> I was saying that if you package it, start small with something you find useful, you can always add more onto it later. Its always easier to get smaller PRs merged , so this will be short and swee for you.

Thanks for the tip, I appreciate your kindness.
