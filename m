From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prismlauncher: 8.3 -> 8.4; refactor
Date: Sat, 06 Jul 2024 07:48:02 +0000
Message-ID: <321851.c2211696614@nixpkgs.nixlore.dev>
In-Reply-To: <321851@nixpkgs.nixlore.dev>
References: <321851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321851#issuecomment-2211696614
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm honestly not convinced. Unless these bugs are somehow critical to the app's operation, they don't really fit the criteria.

Though even if it was critical, I'd ask you to cherry-pick a patch instead.

The refactor also hold a bit of risk to introduce unintended regressions.

It's fine and even expected to let bugs remain in stable but you should never introduce new ones if it's in any way avoidable. At least that's my view on it.

I appreciate you wanting to bring fixes to users ASAP but users of stable want stability, not speed. People who want fixes ASAP use the rolling channel.
