From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fltk14: 1.4.x-2021-12-21 -> 1.4.4, refactor
Date: Sun, 31 Aug 2025 06:43:54 +0000
Message-ID: <401257.c3239826540@nixpkgs.nixlore.dev>
In-Reply-To: <401257@nixpkgs.nixlore.dev>
References: <401257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401257#issuecomment-3239826540
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep, ok. The only "real" failures I'm getting on aarch64-darwin are pre-existing.

Nice. I also ran `nixpkgs-review-gha` again on [Darwin, but with the sandbox off](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/17347951360) and it's giving me the same result.
