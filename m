From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: skip more flaky tests
Date: Thu, 25 Jan 2024 13:29:02 +0000
Message-ID: <283757.c1910223978@nixpkgs.nixlore.dev>
In-Reply-To: <283757@nixpkgs.nixlore.dev>
References: <283757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283757#issuecomment-1910223978
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I allowed to be horrified that the set of flaky test is different for the -bin and for the source-built case?

Every test is a flaky test, only some manifest on hydra that we patch them out. More of a empirical list than some ground truth.
