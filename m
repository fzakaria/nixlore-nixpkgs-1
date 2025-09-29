From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.consul: 1.1.0 -> 1.6.0, use fork from criteo
Date: Mon, 29 Sep 2025 15:18:58 +0000
Message-ID: <425021.c3347608270@nixpkgs.nixlore.dev>
In-Reply-To: <425021@nixpkgs.nixlore.dev>
References: <425021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425021#issuecomment-3347608270
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please let me know if it is preferred to just deprecate `consul` and make a new `py-consul` pkg (the upstream name)  instead of switching the existing (but dead) pkg. The python package would still be imported as `consul`.
