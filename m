From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird3: downgrade 3.1.2 -> 3.0.4
Date: Fri, 30 May 2025 13:21:04 +0000
Message-ID: <412339.c2922385489@nixpkgs.nixlore.dev>
In-Reply-To: <412339@nixpkgs.nixlore.dev>
References: <412339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412339#issuecomment-2922385489
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm, that's unfortunate. But maybe we should just package bird3_0 as well for the time beeing? Always switching between 3.1.x and 3.0.x doesn't seem great.

From my understanding there are plans to continue support for that branch for some time: https://bird.network.cz/pipermail/bird-users/2025-May/018202.html
