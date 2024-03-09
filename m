From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sat, 09 Mar 2024 08:32:56 +0000
Message-ID: <292468.c1986794380@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-1986794380
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> correction: this is no longer encouraged.
> 
> as best i am able to tell, the only person who has a major problem with `meta = with lib;` is you. i am trying to document consensus, and one person's opinion does not consensus make.

I made a similar point here: https://github.com/NixOS/nixpkgs/pull/292120#discussion_r1514555270

To put it bluntly, this needs to be discussed. We cannot force change through partial adoption of previously accepted views without discussion. As far as the previous PRs and issues I have seen, other committers have expressed objections. Relevant changes should not be merged until controversy is settled.
