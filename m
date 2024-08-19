From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picard: pkgs/by-name migration
Date: Mon, 19 Aug 2024 13:31:02 +0000
Message-ID: <335810.c2296587160@nixpkgs.nixlore.dev>
In-Reply-To: <335810@nixpkgs.nixlore.dev>
References: <335810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335810#issuecomment-2296587160
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, Is there any reason to reorder the argument to follow alphabetical order? It seems a bit weird to me, as I believe the previous order makes more sense (the elements follow the order they are used in the derivation)

Alphabetical order is objective and can be easily integrated to `nixfmt` but some other arbitrary logic would be harder.
It is easier to agree on alphabetical order than on some other arbitrary order because everyone already knows alphabetical order, no indoctrination is necessary, everyone easily gets it right and from the start.
