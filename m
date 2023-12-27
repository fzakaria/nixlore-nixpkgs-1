From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_16-bin: 1.6.6 -> 1.6.7
Date: Wed, 27 Dec 2023 02:10:29 +0000
Message-ID: <276980.r1796694625@nixpkgs.nixlore.dev>
In-Reply-To: <276980@nixpkgs.nixlore.dev>
References: <276980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276980#pullrequestreview-1796694625
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From https://discourse.julialang.org/t/julia-v1-6-7-has-been-released/84504:

> We recommend that anyone who needs to use an LTS release and is currently using earlier 1.6 versions upgrade to 1.6.7.

Builds and runs fine for me. I also tried `julia-lts.withPackages ["Plots"]`.

Reviewed-by: thomasjm <thomasjm@users.noreply.github.com>
