From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Wed, 07 Aug 2024 03:09:25 +0000
Message-ID: <331384.r2222548015@nixpkgs.nixlore.dev>
In-Reply-To: <331384@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#pullrequestreview-2222548015
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not a fan of using `'` for naming. How about just `lib.mapRecursiveCond`? Because it won't be specific to attrsets anymore. Still fine to put it under `lib.attrsets` though, we don't really have a better place for it right now :)
