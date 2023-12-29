From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: 2023.11.17-17 -> 2023.12.20-4
Date: Fri, 29 Dec 2023 20:33:51 +0000
Message-ID: <277077.r1799208543@nixpkgs.nixlore.dev>
In-Reply-To: <277077@nixpkgs.nixlore.dev>
References: <277077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277077#pullrequestreview-1799208543
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This version includes affiliate links: https://github.com/organicmaps/organicmaps/pull/6523

I initially considered patching them out, but after reading the ticket I think they are implemented in a user-friendly and non-deceptive way. [The user is made aware of the affiliation](https://github.com/organicmaps/organicmaps/pull/6523#issuecomment-1814388294) and [it's going to be toggleable](https://github.com/organicmaps/organicmaps/pull/6720).

Unfortunately, the above is not true on desktop yet, but it seems to be an oversight: https://github.com/organicmaps/organicmaps/issues/6768

I'll keep an eye on the issue, for now let's keep the package as is

Reviewed-by: fgaz <fgaz@users.noreply.github.com>
