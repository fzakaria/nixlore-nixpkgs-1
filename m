From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_16: init at 1.16.0
Date: Fri, 22 Dec 2023 18:26:39 +0000
Message-ID: <276085.c1867963532@nixpkgs.nixlore.dev>
In-Reply-To: <276085@nixpkgs.nixlore.dev>
References: <276085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276085#issuecomment-1867963532
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While based on master commit `ea8bb2df93b9b8db2619328e690da962eaf99862`, the `elixir-ls` package failed to build when the default version is changed to 1.16, although it looks like upstream support is [forthcoming](https://github.com/elixir-lsp/elixir-ls/commit/ad3473c6ce388c1e6dcb042aea55205e0dc99616). No other build failures, likely thanks to the pinning efforts during #264236.
