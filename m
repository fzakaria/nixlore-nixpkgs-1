From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix build
Date: Wed, 10 Jul 2024 21:49:36 +0000
Message-ID: <325968.c2221589446@nixpkgs.nixlore.dev>
In-Reply-To: <325968@nixpkgs.nixlore.dev>
References: <325968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325968#issuecomment-2221589446
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things have gotten a bit scattered here.

- I think this PR is good to go. I have been trying to get a nixpkgs-review run to finish but keep running into OOMs. The partial results look about in line with what is expected. (80 failures with <50 to go, all of the failures I've checked were already occurring before, just getting stuck on the really big compilations.) I'll still keep trying to push it through,  though.

- Separately, the `pynose` licensing issues are resolved as far as I know. I'm not sure who should call the shots as to whether a package can or should be re-instated in this situation so I'll defer to someone else regarding that. From my perspective though it seems like we're not blocked on license issues anymore.

- Regarding https://github.com/NixOS/nixpkgs/pull/325935, I think I'll close it for now. We can always resurrect it later if we want to use the Alpine patches again (assuming they are updated shortly.)
