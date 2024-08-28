From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networking between docker containers fails unless ~~firewall~~ checkReversePath is disabled
Date: Wed, 28 Aug 2024 20:02:21 +0000
Message-ID: <298165.c2316151275@nixpkgs.nixlore.dev>
In-Reply-To: <298165@nixpkgs.nixlore.dev>
References: <298165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298165#issuecomment-2316151275
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about the docker module disabled checkReversePath?

That seems sensible, but I don't fully understand why this is enabled by default in the first place. Someone with more firewall experience should probably weigh in.
