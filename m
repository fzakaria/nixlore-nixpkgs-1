From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop uses of `libsoup_2_4` where possible
Date: Wed, 23 Apr 2025 08:55:39 +0000
Message-ID: <398783.c2823555353@nixpkgs.nixlore.dev>
In-Reply-To: <398783@nixpkgs.nixlore.dev>
References: <398783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398783#issuecomment-2823555353
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's up with dleyna?

https://github.com/NixOS/nixpkgs/pull/400157

Super annoying to test, but there is a pending update. My "best effort" was seeing it run in journal. The reverse dependents are minimal, and it seems to not care about symbol collisions.
