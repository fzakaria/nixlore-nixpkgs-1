From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Wed, 14 May 2025 23:26:08 +0000
Message-ID: <385960.c2881818262@nixpkgs.nixlore.dev>
In-Reply-To: <385960@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#issuecomment-2881818262
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased on `master`, greatly reduced the number of functions included in this PR (to just those required for the rewrite of `testers.testEqualArrayOrMap`), updated the PR description, and included a breakdown of the line count (most lines belong to tests).
