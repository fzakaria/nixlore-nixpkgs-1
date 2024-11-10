From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel-agent: init at 0.7.4; beszel: 0.6.2 -> 0.7.4
Date: Sun, 10 Nov 2024 13:57:37 +0000
Message-ID: <354978.c2466746807@nixpkgs.nixlore.dev>
In-Reply-To: <354978@nixpkgs.nixlore.dev>
References: <354978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354978#issuecomment-2466746807
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Bot-wxt1221  about your https://github.com/NixOS/nixpkgs/pull/354978#issuecomment-2466711499

> You don't fit CONTRIBUTION.md. 

I re-read CONTRIBUTION.md but I didn't find what I am infringing specifically. Can you elaborate?

(if it's that the addition of a new maintainer should be in its own commit, I am already in `maintainers.nix`).


> Please do following things then I will review it:
>
>    format with nixfmt

Apologies, that wasn't a requirement last time I contributed.

Done using *nixfmt-rfc-style*.

>    remove with lib

~~I don't mind doint that and will do in the next iteration).~~ *edit: done*

~~For future reference/my own self improvement, could you explain what's wrong with it?~~ *edit: thanks for explaining*

>    split maintaiers commit into another committer

(see above: I am already a maintainer)
