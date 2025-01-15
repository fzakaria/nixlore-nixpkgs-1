From: "andrew-myer" <andrew-myer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.74.0 -> 1.104.0
Date: Wed, 15 Jan 2025 18:28:26 +0000
Message-ID: <355763.c2593663577@nixpkgs.nixlore.dev>
In-Reply-To: <355763@nixpkgs.nixlore.dev>
References: <355763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355763#issuecomment-2593663577
X-GitHub-Login: andrew-myer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac I looked at this again. Looks like that `rpds.rpds` error is caused by a mismatch in python versions 
/nix/store/2dv3sdczmkg6wjkn5ama5lgzrzhvj22v-**python3.11**-semgrep-1.96.0/bin/.pysemgrep-wrapped
vs
/nix/store/qbpa6qshrwiljpqszmf4ppv0zbnjfhyk-**python3.12**-rpds-py-0.18.1/lib/python3.12/site-packages/rpds/__init__.py
