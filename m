From: "ndean-bdaii" <ndean-bdaii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Mon, 18 Nov 2024 15:04:02 +0000
Message-ID: <356274.c2483312481@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2483312481
X-GitHub-Login: ndean-bdaii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > At any rate, checking for the `origGrammar` property and either adding a sentinel value or having a fallthrough effect is better defensive coding practice IMO. But that is up to you and your organization's practice. Since it is evident that no other action will take place, I will close the ticket.
> 
> Not sure why you jumped to that conclusion during fact finding. But, it will be helpful to track the problem is the issue remains open..

Apologies for jumping to that conclusion... previous commentary by Nobbz indicated to me that it was a user issue and so I moved to trying to solve it in my own config. But, I do stand by my original assessment that the overlay on line 179 of .../neovim/utils.nix should first check if that attribute exists and have a fallthrough if it doesn't.
