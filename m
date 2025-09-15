From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Mon, 15 Sep 2025 21:47:19 +0000
Message-ID: <421125.r3226431242@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#pullrequestreview-3226431242
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple notes:
- in principle, the goal is good
- the comments referencing the spec are no longer useful, because the spec doc was moved in https://github.com/package-url/purl-spec/issues/657. It might make sense to update them, and maybe make them perma-links.
- this also seems to not be quite complete. E.g. we import all of hackage, it'd make sense to then also support the hackage purls? Is the plan to add support for those later?
