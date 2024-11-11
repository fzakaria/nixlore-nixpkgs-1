From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "systemd: 256.6 -> 256.7"
Date: Mon, 11 Nov 2024 22:25:45 +0000
Message-ID: <355284.c2469191132@nixpkgs.nixlore.dev>
In-Reply-To: <355284@nixpkgs.nixlore.dev>
References: <355284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355284#issuecomment-2469191132
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think at most we should revert the specific patch that’s at fault. It’s far too close to release to do an entire `systemd` rollback; we actually probably can’t ship a different `systemd` with the final release at all

Agreed, if this was earlier then I wouldn't reject this but at this point, we probably should only revert the specific commit in systemd. There's already a revert patch from the issue thread (https://github.com/systemd/systemd/issues/35026#issuecomment-2457322225). We probably could get that into staging-next and revert it after 24.11 branch off.

Edit: didn't see Alyssa's comment appear until after I made this comment.
