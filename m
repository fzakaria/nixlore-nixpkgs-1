From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Add firstAvailableOnHost function
Date: Tue, 07 May 2024 16:25:43 +0000
Message-ID: <304316.c2098850206@nixpkgs.nixlore.dev>
In-Reply-To: <304316@nixpkgs.nixlore.dev>
References: <304316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304316#issuecomment-2098850206
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good points @alyssais. I would be potentially interested in continuing down the path of seeing if a similar function could be workable, but I wonder if a totally different approach would be better: finding a way to have Hydra and/or ofborg check platforms supported having set the host platform to each of a set of options might also solve the problem I described originally of incorrectly limiting platforms for a “package” (by which I mean a particular attribute in all-packages, where `electron` is conceptually one package even though it’s one of two alternatives under the hood).
