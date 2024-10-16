From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-24.05] percona: update packages, init 8.4
Date: Wed, 16 Oct 2024 15:52:54 +0000
Message-ID: <346437.r2372942772@nixpkgs.nixlore.dev>
In-Reply-To: <346437@nixpkgs.nixlore.dev>
References: <346437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346437#pullrequestreview-2372942772
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

FTR: innovation was designed to be the latest feature-release, hence the upgrade to 8.4 is acceptable here (similar examples are linux_latest or nixVersions.git).

The diff in the cherry-pick job is unrelated (`stdenv.hostPlatform.is*` vs `stdenv.is*` mostly).

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
