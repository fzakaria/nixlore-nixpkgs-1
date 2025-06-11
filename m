From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 11:12:49 +0000
Message-ID: <415695.c2962275845@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2962275845
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a valid question, suppose we allow non-commiters (ie, members of nixpkgs-maintainers team) in @NixOS/browser-maintainers.

No, that's not what I meant. I meant them to be maintainers of individual browsers, not part of a bigger team. Once this is possible, there might not need to be a bigger team anymore.

Currently, IIUC, the problem is that non-committers can't update browsers *quickly enough*. They can auto-merge r-ryantm's PRs with the merge-bot already, but the updates might not come in frequently enough.

If they can trigger quicker r-ryantm updates, they can take care of merging those updates quicker, too.

Ofc, this depends on not requiring any more changes than the regular version bump here, because they can't push to the PRs for good reason.

> This would require changes in the merge bot [...], and will require a lot of community trust on those non commiter team members.

No, they can already merge r-ryantm's PRs, so no changes required.
