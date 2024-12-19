From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 51.15 -> 51.17
Date: Thu, 19 Dec 2024 15:32:54 +0000
Message-ID: <365397.c2554647857@nixpkgs.nixlore.dev>
In-Reply-To: <365397@nixpkgs.nixlore.dev>
References: <365397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365397#issuecomment-2554647857
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a chat with @theevilskeleton (the author of the sandbox check) and how to do repackaging well.
As outlined in [this fedi thread](https://social.treehouse.systems/@TheEvilSkeleton/113676105047314912) the sandbox detection patch has caused some waves, which as far as i can tell was indeed the intention.

Their communication to me was nix being fine, because users mostly know to file packaging bugs with the nixpkgs issue tracker, as well as the nix package being well tested in comparison to some other distribution methods. We briefly also discussed a nix-specific detection (like checking `argv0` against `/nix/store` or checking `etc/os-release`, but concluded none of those options are as simple as just a revert patch.

This does not mean we should sit on our laurels and just entirely disregard the problem here. Patching the issue report URL is definitely a good idea. But the patch did not deliberately target nix specifically. So we are still "blessed" in a sense.

Skeli is not a maintainer in nixpkgs, but i do keep contact to them and they definitely know about nix and how our packages work, enough to respect it. But they felt uncomfortable writing a statement in here unprompted, so here i am writing that "by proxy". If i twisted anything, do let me know @theevilskeleton!
