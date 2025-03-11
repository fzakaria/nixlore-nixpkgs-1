From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Attempt to fix nsight.
Date: Tue, 11 Mar 2025 16:58:26 +0000
Message-ID: <384560.c2715079548@nixpkgs.nixlore.dev>
In-Reply-To: <384560@nixpkgs.nixlore.dev>
References: <384560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384560#issuecomment-2715079548
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Amazing, thank you, and sorry for dropping the ball review-wise, it's been hectic. We'll have to run a broader testsuite for the cuda version bump (and check if there are any other PRs open proposing the same change). We also need to reformat the commit messages as per https://github.com/NixOS/nixpkgs/blob/5ab5ab8a5ed098222fa2d8284ad692bdc6617090/CONTRIBUTING.md. E.g. for the cudaPackages bump: https://github.com/NixOS/nixpkgs/commit/1620cc6e9ad6672ebaf2201cbde7a90152ebbef7
