From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 21:48:52 +0000
Message-ID: <399627.r2779480680@nixpkgs.nixlore.dev>
In-Reply-To: <399627@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#pullrequestreview-2779480680
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Third pass, a bit smaller because we're slowly getting there.

What I would like next, as previously announced, is a NixOS test. I'm not sure about the scope, whether one for LiveKit itself makes sense or one for the Element Call stack would be more appropriate.

Now we most likely won't place calls on that test, but it should demonstrate the integration of these options with each other and provide some guarantees, that it keeps working.
