From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/periodic-merges: use nix-backport app's token when merging
Date: Wed, 08 Jan 2025 11:57:47 +0000
Message-ID: <372041.c2577496103@nixpkgs.nixlore.dev>
In-Reply-To: <372041@nixpkgs.nixlore.dev>
References: <372041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372041#issuecomment-2577496103
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened https://github.com/NixOS/org/issues/54 to rename the App to "Nixpkgs CI", which when implemented should give us variables `NIXPKGS_CI_APP_ID` and `NIXPKGS_CI_APP_PRIVATE_KEY`. All uses of `BACKPORT_APP_ID` and `BACKPORT_PRIVATE_KEY` can be switched to the above instead, after that an org owner can unset them.

It would be great to start a little docs section in perhaps `ci/README.md` on the apps :)
