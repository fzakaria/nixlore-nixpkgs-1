From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Make latestCompatibleLinuxPackages always point at a vanilla kernel
Date: Mon, 16 Sep 2024 09:56:32 +0000
Message-ID: <342176.c2352474217@nixpkgs.nixlore.dev>
In-Reply-To: <342176@nixpkgs.nixlore.dev>
References: <342176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342176#issuecomment-2352474217
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change causing this problem apparently also reached stable (i laned on -gnu) which breaks my graphics support. Please backport this PR also to 24.05.
