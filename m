From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: devenv
Date: Wed, 02 Jul 2025 10:22:31 +0000
Message-ID: <420134.c3027306548@nixpkgs.nixlore.dev>
In-Reply-To: <420134@nixpkgs.nixlore.dev>
References: <420134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420134#issuecomment-3027306548
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * This is not the reason stated why my commit was revoked.

"merging his own PRs seconds to minutes after opening them" was indeed one of the [stated reasons](https://github.com/NixOS/nixpkgs-committers/issues/50#issuecomment-2953268555).

> * I am the author and maintainer of the package, that change was merged without my input at all - and [the author of commit agreed that wasn't following the correct workflow](https://github.com/NixOS/nixpkgs/pull/381817#issuecomment-2658749089).

Two wrongs doesn't make a right, as they say. Neither of you followed the correct workflow.

EDIT: I have since learned that insta-merging PRs is not explicitly prohibited in the nixpkgs guidelines, because there are no formal rules for commiters (https://github.com/NixOS/org/issues/122)

> * We have reverted the telemetry in `devenv` itself.

That's great to hear. To be clear, I'm not saying that it's good that your committer right were revoked - I'm merely providing context that others might find useful. I don't know enough about the drama and history here to form an opinion (but the telemetry debacle was pretty disappointing when it happened).
