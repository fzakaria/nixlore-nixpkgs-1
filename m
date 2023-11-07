From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deal: Fix checkPhase error
Date: Tue, 07 Nov 2023 13:15:53 +0000
Message-ID: <266047.c1798485705@nixpkgs.nixlore.dev>
In-Reply-To: <266047@nixpkgs.nixlore.dev>
References: <266047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266047#issuecomment-1798485705
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But what about other potential downstream collisions? I counted 11 other packages (besides `deal`) which rely on `typeguard`. 
If they happen to be in the same dev environment, it will lead to failures. I don't think this is a good way to go here.
