From: "Psjsus4" <Psjsus4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.angr: 9.2.141 -> 9.2.144
Date: Mon, 03 Mar 2025 07:33:59 +0000
Message-ID: <385864.c2693506975@nixpkgs.nixlore.dev>
In-Reply-To: <385864@nixpkgs.nixlore.dev>
References: <385864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385864#issuecomment-2693506975
X-GitHub-Login: Psjsus4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix is for upstream angr to update their code, since we cannot downgrade `unicorn` in `python3Packages`

Is possible to create an `unicorn-angr` that has the downgraded version in `python3Packages` and make `angr` use it in its dependency?
