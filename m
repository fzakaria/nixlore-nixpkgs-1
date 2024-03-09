From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sat, 09 Mar 2024 04:33:29 +0000
Message-ID: <292468.c1986725916@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-1986725916
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was discouraged too.

correction: this is no longer encouraged.

as best i am able to tell, the only person who has a major problem with `meta = with lib;` is you.  i am trying to document consensus, and one person's opinion does not consensus make.

i can drop `meta = with lib` from "acceptable" to "discouraged" if you find someone to second your opinion, i suppose.
