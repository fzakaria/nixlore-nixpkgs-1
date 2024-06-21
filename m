From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foundationdb coredumps on 24.05 calling into `cxx1112regex_traits`
Date: Fri, 21 Jun 2024 17:42:27 +0000
Message-ID: <319537.c2183174887@nixpkgs.nixlore.dev>
In-Reply-To: <319537@nixpkgs.nixlore.dev>
References: <319537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319537#issuecomment-2183174887
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks to me like the implementation of ClusterConnectionString was replaced in newer versions
so not encountering this would probably be a benefit of updating the version, so that may be an option.
(But I am not able to participate in that process.)
