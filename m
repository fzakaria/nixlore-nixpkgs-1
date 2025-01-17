From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-24.11] nixos/alsa: rebirth from the ashes"
Date: Fri, 17 Jan 2025 08:03:10 +0000
Message-ID: <373263.c2597648052@nixpkgs.nixlore.dev>
In-Reply-To: <373263@nixpkgs.nixlore.dev>
References: <373263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373263#issuecomment-2597648052
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer that (unless there's a non-breaking variant you intend to submit to 24.11) since diffs in release-notes are a little awkward.

Done, I've reverted the changes to the instructions and just added a mention to the module in the 25.05 release notes.

After https://github.com/NixOS/nixpkgs/pull/373529 the module could be backported without breaking changes.
