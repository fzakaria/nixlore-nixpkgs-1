From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.uvloop: patch for broken tests
Date: Sat, 26 Apr 2025 15:37:33 +0000
Message-ID: <398352.c2832323345@nixpkgs.nixlore.dev>
In-Reply-To: <398352@nixpkgs.nixlore.dev>
References: <398352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398352#issuecomment-2832323345
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.14 is broken because `greenlet`(dependency) is broken, so can't test that. But hydra doesn't build that, and either way this isn't the topic here - should be fine!
