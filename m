From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.cuda: inherit the ready cudaPackages_XX.cuda-samples
Date: Fri, 12 Jan 2024 06:22:44 +0000
Message-ID: <280386.c1888500575@nixpkgs.nixlore.dev>
In-Reply-To: <280386@nixpkgs.nixlore.dev>
References: <280386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280386#issuecomment-1888500575
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think jetson is out of scope for this PR? Has anyone previously ever built tests.cuda for jetsons or at all?

True, but I'm concerned that if we merge this as-is, `nixpkgs-review` won't work for `aarch64-linux` when targeting Jetsons. Although I suppose that could be a followup fix. What do you think?
