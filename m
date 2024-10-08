From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 1.1.0 -> 1.1.2
Date: Tue, 08 Oct 2024 06:26:38 +0000
Message-ID: <344532.c2398956399@nixpkgs.nixlore.dev>
In-Reply-To: <344532@nixpkgs.nixlore.dev>
References: <344532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344532#issuecomment-2398956399
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR still builds fine on `aarch64-darwin` using
`nix build -o result-344532 github:NixOS/nixpkgs/pull/344532/merge#lowdown`  after the latest changes and rudimentary tests with the build result were successful:

```sh
./result-344532/bin/lowdown -tterm README.ms
./result-344532/bin/lowdown -tms README.ms | groff -Tpdf -ms > README.pdf
```
