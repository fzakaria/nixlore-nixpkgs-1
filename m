From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] build-support/rust/sysroot: remove
Date: Wed, 19 Mar 2025 18:19:37 +0000
Message-ID: <391339.c2737618472@nixpkgs.nixlore.dev>
In-Reply-To: <391339@nixpkgs.nixlore.dev>
References: <391339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391339#issuecomment-2737618472
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI check `cherry-pick-check` complains that the commit content is different from the cherry-picked commit found in the commit message.

The difference seems to caused by conflict resolution, and the only change I made is to select changes from the feature and discard those from the base branch at the spot of conflict.
