From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 19 Mar 2025 20:09:21 +0000
Message-ID: <385366.c2737981616@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2737981616
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mass migration to fetchCargoVendor was something we were pretty much forced into. I myself wasn't expecting the migration to happen so soon. I had tested it in my darwin VM, but I never configured it to have sandboxed builds. Noone else complained, so I thought it was fine.

Also, this issue is very likely a nix bug. It hasn't been reported yet. If you have a step by step way to reproduce the issue maybe consider opening an nix issue.

But before that: I wanted to confirm this: does `fetchgit` also fail for people who have this issue? I would assume yes, but I'd like some confirmation.
(fetchgit is not fetchFromGitHub) (don't forget that you mustn't use an already cached source)
