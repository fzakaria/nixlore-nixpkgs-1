From: "awarrenlove" <awarrenlove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.swoole: 5.0.3 -> 5.1.2
Date: Wed, 07 Feb 2024 17:10:15 +0000
Message-ID: <275176.c1932506043@nixpkgs.nixlore.dev>
In-Reply-To: <275176@nixpkgs.nixlore.dev>
References: <275176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275176#issuecomment-1932506043
X-GitHub-Login: awarrenlove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently there's a fundamental misunderstanding I have with how these extensions are built, as this patch did fix the build for me as well. However, the code referenced in that patch already appears to be included in the v5.1.1 tag (and release) in the GitHub repo, so I would have expected that patch to be effectively a no-op when applied to this new version. Regardless, thank you for fixing this. Sorry I ended up actually contributing very little to this PR in the end.
