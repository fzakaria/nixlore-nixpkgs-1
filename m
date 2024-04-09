From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.limits: fix build failure
Date: Tue, 09 Apr 2024 04:07:00 +0000
Message-ID: <301013.c2044111634@nixpkgs.nixlore.dev>
In-Reply-To: <301013@nixpkgs.nixlore.dev>
References: <301013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301013#issuecomment-2044111634
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems commit 17cf3283e19cfbca062ec02542dc3456479037f7 by @mweinelt fixed the issue by updating `limits` which fixes this issue (see https://github.com/alisaifee/limits/commit/cf7f1e273700987e38e2af734719253785a303b0) 
So this PR has been superseeded
