From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Wed, 23 Apr 2025 11:44:19 +0000
Message-ID: <399404.c2824011911@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2824011911
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs CI failure only happens when merging into `master`, not with this branch, which is due to https://github.com/NixOS/nixpkgs/pull/400426#issuecomment-2823972916 (revert in https://github.com/NixOS/nixpkgs/pull/401102).

Checking out the branch directly produces working docs.
