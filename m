From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galaxy-buds-client: 4.5.2 -> 4.5.4
Date: Thu, 16 Nov 2023 15:11:10 +0000
Message-ID: <267686.c1814646062@nixpkgs.nixlore.dev>
In-Reply-To: <267686@nixpkgs.nixlore.dev>
References: <267686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267686#issuecomment-1814646062
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently I'd forgotten to replace that part in the PR. Very strange that it did not complain about it when I'd built and tested the package. 🤯

Well that's how FOD (fix output derivations) work. Maybe deps.nix also need an update?
