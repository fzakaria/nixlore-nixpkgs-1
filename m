From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: hadrian patch fix for fully_static
Date: Tue, 04 Jun 2024 15:18:08 +0000
Message-ID: <317175.c2147801080@nixpkgs.nixlore.dev>
In-Reply-To: <317175@nixpkgs.nixlore.dev>
References: <317175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317175#issuecomment-2147801080
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, one more thing: You need to remove the `broken` flag from `meta` in the expression since that is based on the problem we are fixing here.
