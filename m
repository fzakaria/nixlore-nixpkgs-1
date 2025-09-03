From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Wed, 03 Sep 2025 19:36:55 +0000
Message-ID: <358586.c3250525344@nixpkgs.nixlore.dev>
In-Reply-To: <358586@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#issuecomment-3250525344
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd´: Thanks a lot for your/this implementation + dedication!
May I ask you, if/how it's possible to use the `GOPROXY` env var during the building process? – I tried a lot, with no luck, to use my [Athens](https://github.com/NixOS/nixpkgs/blob/release-25.05/nixos/modules/services/development/athens.md) proxy, that works with `go install $MODULE$` but not with `nixos-rebuild`).
KR
