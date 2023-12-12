From: "hgmich" <hgmich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil: fix soname of libgerbil on darwin
Date: Tue, 12 Dec 2023 23:54:31 +0000
Message-ID: <273803.c1853046538@nixpkgs.nixlore.dev>
In-Reply-To: <273803@nixpkgs.nixlore.dev>
References: <273803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273803#issuecomment-1853046538
X-GitHub-Login: hgmich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From testing and reviewing hydra, it appears glow-lang has been failing on Darwin for some time. Running `nix run nixpkgs#glow-lang` on recent nixpkgs-unstable produces the same result.
