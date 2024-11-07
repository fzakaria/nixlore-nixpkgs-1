From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: 0.40.1 -> 0.41.1
Date: Thu, 07 Nov 2024 03:12:38 +0000
Message-ID: <353630.c2461232210@nixpkgs.nixlore.dev>
In-Reply-To: <353630@nixpkgs.nixlore.dev>
References: <353630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353630#issuecomment-2461232210
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that this is needed on darwin at least (due to https://github.com/zellij-org/zellij/pull/3668), but I'm having some trouble building this on aarch64-linux through the darwin linux builder (I don't have access to a Linux machine at the moment).
