From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ldso: avoid instance of nixpkgs
Date: Tue, 13 Feb 2024 12:27:07 +0000
Message-ID: <288509.c1941402986@nixpkgs.nixlore.dev>
In-Reply-To: <288509@nixpkgs.nixlore.dev>
References: <288509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288509#issuecomment-1941402986
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The more I think about it, the more I think this is actually fine. The entire way multiarch stuff on x86 is handled is pretty ad-hoc anyway, without a proper abstraction within nixpkgs and/or nixos. Trying to grab the info from elsewhere really might not add much of anything in terms of cleanliness/robustness, until such a general multiarch abstraction exists, at which point all this will need reworking anyway.

Good to leave a comment about where the hardcoded information came from, and why it's hardcoded, though.
