From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networking between docker containers fails unless ~~firewall~~ checkReversePath is disabled
Date: Mon, 09 Dec 2024 18:59:09 +0000
Message-ID: <298165.c2529113097@nixpkgs.nixlore.dev>
In-Reply-To: <298165@nixpkgs.nixlore.dev>
References: <298165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298165#issuecomment-2529113097
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because `networking.firewall.checkReversePath = false;` mitigates this issue, your issue must be different.
