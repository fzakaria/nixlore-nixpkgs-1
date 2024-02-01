From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grails: 6.1.0 -> 6.1.2
Date: Thu, 01 Feb 2024 19:41:24 +0000
Message-ID: <274474.r1857458654@nixpkgs.nixlore.dev>
In-Reply-To: <274474@nixpkgs.nixlore.dev>
References: <274474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274474#pullrequestreview-1857458654
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Shows help text like before when run with `JAVA_HOME=...`:

nix-build -A grails && JAVA_HOME=$(nix-instantiate --json --eval -E "(import ./. {}).jdk.home" | jq -r) ./result/bin/grails  --help

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
