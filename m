From: "ndean-bdaii" <ndean-bdaii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Mon, 18 Nov 2024 14:14:56 +0000
Message-ID: <356274.c2483166379@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2483166379
X-GitHub-Login: ndean-bdaii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way for `nix` to ignore an error on the build? Seems crazy that one commit in `nixpkgs` can block everything else from deploying. Since I don't want to locally maintain a fork of `nixpkgs`, it's not feasible for me to revert the commit.

At any rate, checking for the `origGrammar` property and either adding a sentinel value or having a fallthrough effect is better defensive coding practice IMO. But that is up to you and your organization's practice. Since it is evident that no other action will take place, I will close the ticket.
