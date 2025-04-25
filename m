From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus: 6.11.0 -> 6.12.0
Date: Fri, 25 Apr 2025 21:00:13 +0000
Message-ID: <401854.c2831421981@nixpkgs.nixlore.dev>
In-Reply-To: <401854@nixpkgs.nixlore.dev>
References: <401854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401854#issuecomment-2831421981
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is blocked on https://github.com/lxc/incus/issues/1994
We use preseed for bootstrapping the test host, and it's failing, so unsure if there are any further issues until that gets fixed.
