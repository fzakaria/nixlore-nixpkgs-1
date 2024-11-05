From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: 0.40.1 -> 0.41.1
Date: Tue, 05 Nov 2024 22:09:44 +0000
Message-ID: <353630.c2458243368@nixpkgs.nixlore.dev>
In-Reply-To: <353630@nixpkgs.nixlore.dev>
References: <353630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353630#issuecomment-2458243368
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can patch `zellij-utils/Cargo.toml` to depend on `isahc` without the static-curl feature.
