From: "will" <will@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal_1_14: drop
Date: Thu, 03 Apr 2025 12:16:44 +0000
Message-ID: <395500.c2775602950@nixpkgs.nixlore.dev>
In-Reply-To: <395500@nixpkgs.nixlore.dev>
References: <395500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395500#issuecomment-2775602950
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem with dropping 1.14 is that 1.15 (and 1.15.1) broke support for the (afaik only) ssh library https://github.com/spider-gazelle/ssh2.cr/issues/22 https://github.com/crystal-lang/crystal/pull/15377

It has been convenient for me to have 1.14 around to fall back to, but also I suppose it wouldn't be the end of the world to pin an extra old version of nixpkgs to still keep 1.14 around. So I'm not against dropping it, just wanted to share this problem.
