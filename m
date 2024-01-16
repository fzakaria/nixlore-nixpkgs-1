From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.asn1tools: disable failing tests
Date: Tue, 16 Jan 2024 13:45:47 +0000
Message-ID: <281313.c1893773912@nixpkgs.nixlore.dev>
In-Reply-To: <281313@nixpkgs.nixlore.dev>
References: <281313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281313#issuecomment-1893773912
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 281313` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- crackmapexec
- crackmapexec.dist
- netexec
- netexec.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist

  19 packages built:

- asn1editor
- asn1editor.dist
- echidna
- python311Packages.aardwolf
- python311Packages.aardwolf.dist
- python311Packages.asn1tools
- python311Packages.asn1tools.dist
- python311Packages.eth-account
- python311Packages.eth-account.dist
- python311Packages.eth-keyfile
- python311Packages.eth-keyfile.dist
- python311Packages.eth-keys
- python311Packages.eth-keys.dist
- slither-analyzer (python311Packages.slither-analyzer)
- slither-analyzer.dist (python311Packages.slither-analyzer.dist)
- python311Packages.web3
- python311Packages.web3.dist
- python312Packages.asn1tools
- python312Packages.asn1tools.dist
