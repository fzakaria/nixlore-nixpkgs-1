From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Sat, 06 Jul 2024 00:22:25 +0000
Message-ID: <321649.c2211533760@nixpkgs.nixlore.dev>
In-Reply-To: <321649@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#issuecomment-2211533760
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor follow-up on issue, its related to a assumption in nixpkgs trying to source the output: https://github.com/Mic92/nixpkgs-review/issues/407.

I think i'll end up moving the outputs into a $out/hosts pattern. Suggestions?
