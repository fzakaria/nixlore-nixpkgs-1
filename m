From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 05 Dec 2023 18:27:26 +0000
Message-ID: <269551.c1841370902@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1841370902
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * There seem to be two subjects which probably require separate guides: "how to run non-nix executables on nixos," and "packaging approaches when source is not available." Did you want me to write them both? Just one? Which?

The former. Pretty much just the text from the error message, but on nix.dev.

> Did you mean to imply that the message here should also be shortened to the point of mostly just being a link to those guides on nix.dev? I think the message should summarize the 4 possible solutions, even if that information is available elsewhere. Clearly some disagree and some agree. I don't want to dig my feet in on the issue too much, but I think it deserves a bit more discussion, still.

Hmm I personally think we should avoid duplicate information when possible. In this case especially because nix.dev and the error message can easily get out of sync. So I'd prefer having more or less just a link to nix.dev in the error message.
