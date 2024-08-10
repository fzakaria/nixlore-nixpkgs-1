From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: add patch to fix hydra failure
Date: Sat, 10 Aug 2024 21:36:39 +0000
Message-ID: <333764.c2282283096@nixpkgs.nixlore.dev>
In-Reply-To: <333764@nixpkgs.nixlore.dev>
References: <333764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333764#issuecomment-2282283096
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

w.r.t deduplicating patches: I've been considering just adding them to `generic.nix`. I don't want to complicate this too much now; that's best left for another time. (and I have a code cleanup PR cooking, that will finally deprecate those weird `withPrefetchedSources` and `withTools` functions!)
