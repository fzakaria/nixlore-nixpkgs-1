From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "e2fsprogs: build fuse2fs on darwin"
Date: Wed, 04 Sep 2024 16:08:48 +0000
Message-ID: <339412.c2329469603@nixpkgs.nixlore.dev>
In-Reply-To: <339412@nixpkgs.nixlore.dev>
References: <339412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339412#issuecomment-2329469603
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’ve circled back around to https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1712951994 here. I agree that we should just gate the problematic dependencies behind a single feature flag and use that for the compiler tools.
