From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lix_2_92: init at 2.92.0
Date: Wed, 26 Mar 2025 18:01:37 +0000
Message-ID: <375030.c2755339837@nixpkgs.nixlore.dev>
In-Reply-To: <375030@nixpkgs.nixlore.dev>
References: <375030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375030#issuecomment-2755339837
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're going to go with #393444 instead, which has been adapted from this PR now that parts of this have been merged in other PRs, and just not update `lixPackageSets.stable` to the new version on account of the `curl` bug.
