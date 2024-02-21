From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `hls-plugin-api` 2.6.0.0 on `haskell-updates` branch
Date: Wed, 21 Feb 2024 06:04:20 +0000
Message-ID: <290358.c1955954435@nixpkgs.nixlore.dev>
In-Reply-To: <290358@nixpkgs.nixlore.dev>
References: <290358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290358#issuecomment-1955954435
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be fixed with the next HLS release. LSP version matches NixPkgs:
https://github.com/haskell/haskell-language-server/blob/310b842ef0cc650596d37414129092abe8fe2eb4/hls-plugin-api/hls-plugin-api.cabal#L72

```
* legacyPackages.x86_64-linux.haskellPackages.lsp (2.4.0.0)
  Haskell library for the Microsoft Language Server Protocol
```
