From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/sway: add enableRealtime option"
Date: Sat, 04 Nov 2023 16:46:04 +0000
Message-ID: <263206.r1713821654@nixpkgs.nixlore.dev>
In-Reply-To: <263206@nixpkgs.nixlore.dev>
References: <263206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263206#pullrequestreview-1713821654
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is the way to go for now.  It's become clear that the best way to do this is with PAM, which isn't Sway-specific, so we don't need the `enableRealtime` option.  Reverting this will get a fix out for people who have had JACK or SANE broken by this and don't understand why, and remove the time pressure to fix this properly.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
