From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Mon, 24 Jun 2024 22:40:38 +0000
Message-ID: <271597.c2187541931@nixpkgs.nixlore.dev>
In-Reply-To: <271597@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#issuecomment-2187541931
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, a conscious decision to adopt the PEP518/621 lingo in the Python-specific builders.

it's not clear to me reading just this PR thread if there is wide agreement in adopting python-specific lingo at this level within nixpkgs. at least, in the handful of people who weighed in here, the issue of naming/jargon was mentioned more than once. honestly, i don't mean to bikeshed, and if this was discussed more thoroughly in a different thread then link me there and i'll be quiet. yet i think it has to be acknowledged that this has real repercussions (some bad, some good) for first-time packagers. new contributors have a hard enough time writing their first package. it's made worse if none of the knowledge learned in that first package carries through to their second package.
