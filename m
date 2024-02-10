From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Elisp updates
Date: Sat, 10 Feb 2024 08:22:17 +0000
Message-ID: <280829.c1936929972@nixpkgs.nixlore.dev>
In-Reply-To: <280829@nixpkgs.nixlore.dev>
References: <280829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280829#issuecomment-1936929972
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have not reviewed any Elisp update PR. What should I do during the review? (cc @adisbladis)

Here is what I usually do:

- Check the nix-community hydra

That should cover most outright build failures.

- Rebuild your system with the updated package set

Since Emacs updates started going to staging this is harder to do.
I'd cherry-pick relevant commits on top of unstable to test.
