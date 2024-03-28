From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Thu, 28 Mar 2024 19:05:39 +0000
Message-ID: <294347.c2025916786@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2025916786
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the hardest part was done. Many thanks!
And apologies for my rude and less-than-civil interventions.

Now if you allow me a suggestion: 

Split this pull request in two pull requests.

- The first one that merely defines and documents the `meta.repository` field; i.e. without the auto-filling heuristics and logic;
- The second stacked above the first, containing both the definition and the heuristics you are developing here.

This way the first one can be merged independently of the second, allowing some "beta testing" (and especially the `src.meta.repository` thing - I am particularly excited!).
