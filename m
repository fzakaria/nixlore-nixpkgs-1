From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] python312Packages.tldextract: 5.1.2 -> 5.1.3
Date: Fri, 06 Dec 2024 13:51:13 +0000
Message-ID: <362363.c2523298946@nixpkgs.nixlore.dev>
In-Reply-To: <362363@nixpkgs.nixlore.dev>
References: <362363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362363#issuecomment-2523298946
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `python3Packages.scrapy` check failure doesn't seem quite reproducible but occurs more than once on my machine. I suspect the check failure is related to some resource usage and would only happen when building a large amount of stuff simultaneously.
