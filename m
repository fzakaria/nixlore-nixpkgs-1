From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nanovg and monomer can build on darwins
Date: Wed, 16 Oct 2024 23:45:06 +0000
Message-ID: <348537.c2418149870@nixpkgs.nixlore.dev>
In-Reply-To: <348537@nixpkgs.nixlore.dev>
References: <348537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348537#issuecomment-2418149870
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Mark this PR a draft.
2. Rebase your commit onto haskell-updates and force push.
3. Change the base of this pr to haskell-updates
4. Unmark draft.

Then maybe rerun the script and hopefully the webkit changes disappear.
