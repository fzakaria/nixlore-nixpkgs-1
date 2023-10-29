From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.27.1 -> 1.27.7 [ backport 23.05 ]
Date: Sun, 29 Oct 2023 09:33:20 +0000
Message-ID: <263966.c1784047221@nixpkgs.nixlore.dev>
In-Reply-To: <263966@nixpkgs.nixlore.dev>
References: <263966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263966#issuecomment-1784047221
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could do that, yes. I would argue however that bringing in an old package is pretty easy in NixOS compared to other places, and the really really scarce resource is maintainer time. I'm not so sure drawing yet more on it with more than one release is a great idea, compared to the relatively small benefit.
