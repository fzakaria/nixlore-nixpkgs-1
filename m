From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colobot: 0.2.1-alpha -> 0.2.2-alpha
Date: Sun, 20 Apr 2025 19:14:56 +0000
Message-ID: <398836.r2780313909@nixpkgs.nixlore.dev>
In-Reply-To: <398836@nixpkgs.nixlore.dev>
References: <398836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398836#pullrequestreview-2780313909
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested basic functionality on x86_64-linux.

Also, I was able to build both `colobot` and `colobot-data` with enabled parallel building, so I think we can remove `enableParallelBuilding = false;`.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
