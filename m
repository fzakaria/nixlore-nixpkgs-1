From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.27.8 -> 3.28.2
Date: Mon, 05 Feb 2024 08:20:24 +0000
Message-ID: <285472.c1926440034@nixpkgs.nixlore.dev>
In-Reply-To: <285472@nixpkgs.nixlore.dev>
References: <285472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285472#issuecomment-1926440034
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no preference whether we merge #275284 first and then rebase this one, or go straight for this one (assuming they are on-par in terms of changes). On any case, though, this one should target `staging` rather than `master` (https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds)
