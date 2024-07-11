From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix build
Date: Thu, 11 Jul 2024 00:34:31 +0000
Message-ID: <325968.c2221769427@nixpkgs.nixlore.dev>
In-Reply-To: <325968@nixpkgs.nixlore.dev>
References: <325968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325968#issuecomment-2221769427
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot that things like Tensorflow would be in the build chain…

It was at 78 failures after >1,400 successful builds and 239 builds left to finish, which seems good to me. I forgot to start the job in the builder in `tmux` so I’ll leave it at that for now. If you get a full `nixpkgs-review` report I can do an automated check against the latest Hydra unstable job and the one before the 3.12 merge.
