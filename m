From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 30 Jul 2025 15:20:24 +0000
Message-ID: <419593.rc2243067080@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc2241030643@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc2241030643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2243067080
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover-stroke/default.nix b/pkgs/development/python-modules/plover-stroke/default.nix

To be clear: I understand your rationale and it's entirely valid. I felt that nonetheless it made more sense to merge the PR and then make a follow-up one. Neither of us is right here since there are no guidelines for that. My opinion seems to be in the minority, so I'll defer to you, but my opinion that the more 'correct' thing to do would be to merge the PR remains unchanged. If you want to discuss rationales, let's do it in https://github.com/NixOS/nixpkgs/issues/387072, otherwise I'm perfectly fine kicking this can down the road.

In case you interpreted my message as trying to subtly call you out: Sorry! That was not my intention, but I can absolutely see how it could be interpreted that way. I was trying to show that what counts as a 'rule' in nixpkgs-land is unfortunately rather flexible and depends on the person reviewing your PR.
