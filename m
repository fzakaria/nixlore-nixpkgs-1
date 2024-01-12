From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Fri, 12 Jan 2024 10:20:55 +0000
Message-ID: <276050.c1888822770@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1888822770
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> What do you mean by the hash of darwin tools? do you mean like the artifact hashes for darwin? because these are only used after building flutter_tools.

Yes

> And in general it seems that every dart package is failing on darwin, not related to flutter.

Then focus in make sure that the artifacts and other related hashes are correct but focus on fixing build on Linux. Fix Darwin if you have the resources (Mac). If someone on Mac really cares then they can submit a follow up PR later.
