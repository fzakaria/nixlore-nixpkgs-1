From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Sun, 12 May 2024 21:43:05 +0000
Message-ID: <306457.r2051460729@nixpkgs.nixlore.dev>
In-Reply-To: <306457@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#pullrequestreview-2051460729
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retracting my change request, since I'm realizing that this is mainly about using the built-in ssh server. That's a use case that I simply don't have, but happen to know that @emilylange does. So I'll trust her expertise on this.

I'd still like to leave one self-quote from the resolved thread for posterity, because I feel like it meaningfully adds to the conversation.

> Even when running a server without a reverse proxy, I prefer binding to high ports and then just redirecting the appropriate low ports via firewall.
