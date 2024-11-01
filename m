From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sogo: 5.11.0 -> 5.11.2
Date: Fri, 01 Nov 2024 11:05:37 +0000
Message-ID: <349490.r2409877278@nixpkgs.nixlore.dev>
In-Reply-To: <349490@nixpkgs.nixlore.dev>
References: <349490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349490#pullrequestreview-2409877278
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am not in a situation to build and try right now, will look into the results tonight.

Note: can you also remove the `with lib;` in meta since it's an anti-pattern #208242
