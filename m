From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dpdk: 24.07 -> 25.03
Date: Tue, 29 Apr 2025 15:17:19 +0000
Message-ID: <402786.r2804085967@nixpkgs.nixlore.dev>
In-Reply-To: <402786@nixpkgs.nixlore.dev>
References: <402786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402786#pullrequestreview-2804085967
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the VPP changes with the module tests from #347797, everything LGTM. The `os-release-fake` fix isn't ideal, but I don't know of any better solution.

Reviewed-by: maevii <maevii@users.noreply.github.com>
