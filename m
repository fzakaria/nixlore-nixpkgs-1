From: "choreutes" <choreutes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Mon, 20 Jan 2025 21:45:30 +0000
Message-ID: <354823.c2603268946@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2603268946
X-GitHub-Login: choreutes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey everyone, sorry for zombie bumping this, but I figured this might be the most appropriate place to ask: I just pulled the upgrade from unstable via an overlay (I'm on 24.11 stable otherwise) and afterwards papis started telling me that it is missing whoosh. And indeed I can see that the dependency on whoosh disappeared with the upgrade. I guess I can easily fix papis on my end by switching to the plain python cache. But I'm still curious if the removal was by design and if so what the reason was.

Apart from that, thanks for bringing the upgrade to nixpkgs, I really appreciate it!
