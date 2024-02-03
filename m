From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.1.0 -> 4.1.1
Date: Sat, 03 Feb 2024 13:59:46 +0000
Message-ID: <285539.c1925329130@nixpkgs.nixlore.dev>
In-Reply-To: <285539@nixpkgs.nixlore.dev>
References: <285539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285539#issuecomment-1925329130
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for not being responsive recently. I'll take a look tomorrow and inspect the impact of backporting.

:+1: 

> I don't quite get it. It seems that most updates change only the versions and hashes.

Those packages have also been upgraded between 4.0.2 and and 4.1.0 so cherry-picking the upstream commits is very likely to conflict and we are going to need to create and maintain an out of tree patch.
