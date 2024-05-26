From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport_15: 15.2.2 -> 15.3.7, teleport_14: 14.3.0 -> 14.3.20, teleport_13: remove
Date: Sun, 26 May 2024 20:29:46 +0000
Message-ID: <314573.c2132387357@nixpkgs.nixlore.dev>
In-Reply-To: <314573@nixpkgs.nixlore.dev>
References: <314573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314573#issuecomment-2132387357
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _However_ if you're not certain that 13.x has 6 months more support planned, I'd suggest that now is the time to remove it, and we'll try backporting that removal to 24.05 so we don't have to support it until November.

Good point, thanks. Will push a remove instead. Should I raise the backport of removal to 24.05?

Also, where does v14 fall on this? It will likely be supported until late October to November of 2024, so most of 24.05's lifecycle. Teleport has slightly more frequent schedule than NixOS (every 4-5 months).
