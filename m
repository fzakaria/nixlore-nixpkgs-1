From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: fails when using /run/secrets
Date: Sun, 07 Jul 2024 10:49:06 +0000
Message-ID: <325228.c2212405877@nixpkgs.nixlore.dev>
In-Reply-To: <325228@nixpkgs.nixlore.dev>
References: <325228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325228#issuecomment-2212405877
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens due to this code path.

https://github.com/blakeblackshear/frigate/blob/188a7de467ca378136ecadc71cbcee2a7226a045/frigate/config.py#L61-L67

I doubt they'll want a patch for that, so I'm applying one downstream.
