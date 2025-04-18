From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: drop due to upstream EOL
Date: Fri, 18 Apr 2025 13:03:33 +0000
Message-ID: <399426.c2815412543@nixpkgs.nixlore.dev>
In-Reply-To: <399426@nixpkgs.nixlore.dev>
References: <399426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399426#issuecomment-2815412543
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think considering the rather low amount of rebuilds this could also point at master.

Pointing to staging has the upside of delaying when this change is going to end up in unstable, which IMO is an upside given that Node.js 18.x is not yet EOL – no strong feelings though, if it makes reviewing harder I can try to do the dance to change the base branch.
