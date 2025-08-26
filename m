From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lack of reliable feedback channel for PRs
Date: Tue, 26 Aug 2025 22:58:47 +0000
Message-ID: <356607.c3225990617@nixpkgs.nixlore.dev>
In-Reply-To: <356607@nixpkgs.nixlore.dev>
References: <356607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356607#issuecomment-3225990617
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ultimately, people are more important than code, thus we can live with potentially suboptimal code merged temporarily.

I'm not sure whether this is the optimal setting of priorities. The nix* ecosystem has great potential for ensuring quality of software supply chain, and thus can play an important role in sovereign tech. But this requires working QA. If we allow "suboptimal" code being merged merely because of personal, non-auditable decisions of single participants, this can greatly reduce the dependability of the whole ecosystem. That being said, such priorities are probably better discussed on Discourse.

But even if we say people are more important that code, what you suggest does only implement said priorities if the people are PR authors. Code owners and maintainers are often also people. Thus, under said priorities, their decisions should also beat code quality, meaning that they should have a means to block arbitrary people from filing PRs against their code. If we can't implement that, we should also refrain from blocking code owners and maintainers from responding to the PRs.

Especially considering that their are occasional complaints about unmaintained packages, treating maintainers as second-class citizens of our ecosystem is demotivating, and thus doesn't seem to be a sustainable move.
