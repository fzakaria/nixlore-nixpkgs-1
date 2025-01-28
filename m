From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] Kernel updates for 2025-01-23
Date: Tue, 28 Jan 2025 22:31:34 +0000
Message-ID: <376233.r2579561280@nixpkgs.nixlore.dev>
In-Reply-To: <376233@nixpkgs.nixlore.dev>
References: <376233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376233#pullrequestreview-2579561280
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- code LGTM
- failing CI jobs: darwin should be irrelevant for this linux kernel package update; linux-aarch64 builds just timed out, didn't fail
- I've cherry-picked these PR's commits onto a nixpkgs fork, the amd64 systems boot fine with 6.6.74.

Reviewed-by: osnyx <osnyx@users.noreply.github.com>
