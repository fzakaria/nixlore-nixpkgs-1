From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] gopher: 3.0.17 -> 3.0.19
Date: Thu, 05 Jun 2025 15:12:11 +0000
Message-ID: <414251.c2944939782@nixpkgs.nixlore.dev>
In-Reply-To: <414251@nixpkgs.nixlore.dev>
References: <414251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414251#issuecomment-2944939782
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the warning require changes? I cherry-picked with `-x` and the commit is on `master`. I'm guessing it's happening because the commit updating from 3.0.17 -> 3.0.18 isn't on `release-25.05`, but is on `master`, which the original commit is based off of.
