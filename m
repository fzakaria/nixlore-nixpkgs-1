From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 2.0.1 -> 2.0.3
Date: Mon, 04 Mar 2024 18:15:56 +0000
Message-ID: <291469.c1977185822@nixpkgs.nixlore.dev>
In-Reply-To: <291469@nixpkgs.nixlore.dev>
References: <291469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291469#issuecomment-1977185822
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see, so[ it's required](https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-mainProgram) to use `nix run nixpkgs#xgboost`? Fun - setting it. Thanks!
