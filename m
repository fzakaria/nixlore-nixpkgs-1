From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch2pr: init at 0.22.0
Date: Sat, 24 Feb 2024 12:11:59 +0000
Message-ID: <291104.c1962344797@nixpkgs.nixlore.dev>
In-Reply-To: <291104@nixpkgs.nixlore.dev>
References: <291104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291104#issuecomment-1962344797
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please fix the hash:

```text
error: hash mismatch in fixed-output derivation '/nix/store/ahlbf86vhmyqb2dzhrkb75731skjm8qz-source.drv':
         specified: sha256-mWpCyZ6T9q6wL5PyRRptWL9sf+QPydU1onqmjLQxiZk=
            got:    sha256-NG6I7tsgmKV5dzBX/f/FxSpfi1pZ5EWMmkIW2l3u6Is=
```
