From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: drop due to upstream EOL
Date: Fri, 18 Apr 2025 13:11:48 +0000
Message-ID: <399426.c2815425372@nixpkgs.nixlore.dev>
In-Reply-To: <399426@nixpkgs.nixlore.dev>
References: <399426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399426#issuecomment-2815425372
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pointing to staging has the upside of delaying when this change is going to end up in unstable, which IMO is an upside given that Node.js 18.x is not yet EOL – no strong feelings though, if it makes reviewing harder I can try to do the dance to change the base branch.

My counter argument for that is that delaying this change means it will take even longer for people to realise that something broke and it needs to be fixed, so IMO this is better to go to the `master` branch instead of `staging`.
