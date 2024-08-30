From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Fri, 30 Aug 2024 17:38:52 +0000
Message-ID: <338264.c2322042589@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2322042589
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s okay to maintain separate versions for a time if required to do a migration. For instance, are there existing in‐tree packages using Bazel that would be broken by the fetcher changes (e.g. because they have dependency hashes that would be invalidated)? In that case it’d definitely be best to add another version for now until we can sort things out. If everything in Nixpkgs should otherwise keep working, I think it’s okay to go from one suboptimal situation to another, perhaps with a release note.

(And yeah, I’m a big FOD blob hater, personally! But they can be hard to forgo without checking huge lock files into Nixpkgs, depending on the ecosystem…)
