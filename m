From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Headscale service wait before restart
Date: Thu, 15 May 2025 09:03:17 +0000
Message-ID: <400053.c2883097993@nixpkgs.nixlore.dev>
In-Reply-To: <400053@nixpkgs.nixlore.dev>
References: <400053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400053#issuecomment-2883097993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, delaying the restarts can be very helpful but

> By specifying the sleep between restarts, that limit will now not be reached, and the service will restart properly forever

should we do that or just stop after 5 tries?
