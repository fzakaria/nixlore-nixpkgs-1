From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix transitive dependencies
Date: Thu, 18 Jan 2024 17:37:27 +0000
Message-ID: <281213.c1898928967@nixpkgs.nixlore.dev>
In-Reply-To: <281213@nixpkgs.nixlore.dev>
References: <281213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281213#issuecomment-1898928967
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to let you know @katexochen that 2.56.0 tests are still failing if we take up this PR as the base and update.

I will try and investigate further by pinning all the `requirements.txt` (tag for the 2.56.0 release upstream) dependencies this week-end hopefully.
