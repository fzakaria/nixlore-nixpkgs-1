From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pre-commit: fix import bug for built-in hooks
Date: Sat, 21 Sep 2024 06:44:43 +0000
Message-ID: <342436.c2365030667@nixpkgs.nixlore.dev>
In-Reply-To: <342436@nixpkgs.nixlore.dev>
References: <342436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342436#issuecomment-2365030667
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But might be worth documenting it a bit further or put out a warning? From reading the code, I think a user running into broken system hooks might have to read this nix code to learn that there are meta builds as well?

This fixes the *meta* hooks, I'm not aware of it fixing any system hooks. I've not observed broken system hooks in relation to this fix.

@MatrixManAtYrService, would you be OK to field the other questions, as the original author of the fix? (I just wrote the tests to verify the fix.)
