From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: backport patch for GHSA-f946-j5j2-4w5m
Date: Wed, 02 Jul 2025 14:19:52 +0000
Message-ID: <421774.c3028063710@nixpkgs.nixlore.dev>
In-Reply-To: <421774@nixpkgs.nixlore.dev>
References: <421774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421774#issuecomment-3028063710
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it intentionally breaks

Hence the "should not", i am aware this is making assumptions about our consumers of jq.
From looking through jq uses, it is mostly used in trivial ways in nixpkgs, i'd be surprised if we have something packaged that breaks (though that claim is incredibly hard to verify)
