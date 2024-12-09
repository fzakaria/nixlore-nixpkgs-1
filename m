From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networking between docker containers fails unless ~~firewall~~ checkReversePath is disabled
Date: Mon, 09 Dec 2024 14:14:03 +0000
Message-ID: <298165.c2528078209@nixpkgs.nixlore.dev>
In-Reply-To: <298165@nixpkgs.nixlore.dev>
References: <298165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298165#issuecomment-2528078209
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether it's the same issue,  but I can't access the host from a container (that's not on the `host` network) unless I disable the firewall. `networking.firewall.checkReversePath = false;` and adding `docker0` to `networking.firewall.trustedInterfaces` doesn't fix the problem.
