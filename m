From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {apache,caddy,nginx}: not "before" ACME certs using DNS validation
Date: Sat, 09 Nov 2024 19:30:58 +0000
Message-ID: <336412.c2466420896@nixpkgs.nixlore.dev>
In-Reply-To: <336412@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412#issuecomment-2466420896
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to investigate and report the issue!  
I pushed a quick fix at [ThinkChaos:nixpkgs:fix/acme-account-ordering](https://github.com/NixOS/nixpkgs/compare/master...ThinkChaos:nixpkgs:fix/acme-account-ordering) that prioritizes DNS validated certs for leadership. I'll do more testing and open a PR.
