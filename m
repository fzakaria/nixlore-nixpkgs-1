From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roblox-studio: init at 0.681.0.6810806
Date: Sat, 06 Jun 2026 16:23:59 +0000
Message-ID: <424118.c4639653792@nixpkgs.nixlore.dev>
In-Reply-To: <424118@nixpkgs.nixlore.dev>
References: <424118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424118#issuecomment-4639653792
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible that the originally computed hash was just wrong? The source could have happened to download incorrectly at first. Even if you're right, how do we know that happens for _this_ package as well? You said you observed the problem after a week, but it's been almost a _year_ for this package and the hash is still valid.

Huh weird and I did correctly computed the hash at the time. For my pr following the same thing as this pr, but the only difference is it's for roblox app not roblox studio. If it happens an issue would arise in hydra and users using this package.
