From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Wed, 13 Aug 2025 14:44:28 +0000
Message-ID: <425555.c3184231799@nixpkgs.nixlore.dev>
In-Reply-To: <425555@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#issuecomment-3184231799
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Some people are going to want to build custom, and hence unsigned, versions of bitcoin, so I do think we want this check to optional, but on by default.  I suggest making it `gnupg ? null` in the argument list.  To disable the check you could add a new flag, or you could make it so the entire check is skipped when `builderKeys` is the empty list.~
