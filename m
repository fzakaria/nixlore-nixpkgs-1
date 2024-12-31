From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghostty: improve darwin expression
Date: Tue, 31 Dec 2024 07:38:40 +0000
Message-ID: <369529.r2526235938@nixpkgs.nixlore.dev>
In-Reply-To: <369529@nixpkgs.nixlore.dev>
References: <369529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369529#pullrequestreview-2526235938
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Doesn't open for me

https://github.com/user-attachments/assets/9598c461-9a91-4f13-a014-f1c5a8ab7311
```sh
$ spctl -a -vv ./result/Applications/Ghostty.app/
./result/Applications/Ghostty.app/: a sealed resource is missing or invalid
```
Have you disabled System Integrity Protection (check with `csrutil status`)?

EDIT: Removed all the modifications in the resources folder and it's working
