From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinxcontrib-jinjadomain: init at 0.5.1
Date: Wed, 04 Dec 2024 09:43:04 +0000
Message-ID: <335822.r2477871446@nixpkgs.nixlore.dev>
In-Reply-To: <335822@nixpkgs.nixlore.dev>
References: <335822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335822#pullrequestreview-2477871446
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to import
```
File "/nix/store/7kw00538z4xgdcmimsa82xi0bpj5hywb-python3.12-sphinxcontrib-jinjadomain-0.5.1/lib/python3.12/site-packages/sphinxcontrib/jinjadomain.py", line 80
    content.sort(key=lambda (k, v): k)
                            ^^^^^^
SyntaxError: Lambda expression parameters cannot be parenthesized
```
