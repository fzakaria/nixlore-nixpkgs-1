From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Wed, 13 Mar 2024 11:48:10 +0000
Message-ID: <293312.c1994197238@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#issuecomment-1994197238
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes and that's exactly my point. If it's not an issue for other packages, why would it be an issue for Yuzu?

I am arguing it is an issue for other packages, it is just more difficult to track.

Yuzu/Citra kinda was really easy to reason its removal because it was in news everywhere, but most packages will disappear in the world and nobody will blink an eye. But my argument here is that if we find those packages we also need to remove them from nixpkgs.
