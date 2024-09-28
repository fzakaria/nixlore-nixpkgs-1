From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA proprietary drivers fail on Wayland with the latest Linux kernel in NixOS unstable (24.11)
Date: Sat, 28 Sep 2024 12:46:00 +0000
Message-ID: <343774.c2380629222@nixpkgs.nixlore.dev>
In-Reply-To: <343774@nixpkgs.nixlore.dev>
References: <343774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343774#issuecomment-2380629222
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can maybe try to get the patch to apply for the proprietary modules as @Kiskae mentioned in the PR but I didn't want to invest more time. PRs are welcome though. Until then we have to wait for Nvidia to fix it. Note that the production version has been fixed by Nvidia and has been merged into nixpkgs in #344524.
