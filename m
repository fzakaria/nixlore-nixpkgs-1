From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.oras: 0.1.30 -> 0.2.2
Date: Sun, 08 Sep 2024 00:16:10 +0000
Message-ID: <339692.c2336490569@nixpkgs.nixlore.dev>
In-Reply-To: <339692@nixpkgs.nixlore.dev>
References: <339692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339692#issuecomment-2336490569
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dep-scan build fails with
```
Checking runtime dependencies for owasp_depscan-5.4.3-py3-none-any.whl
  - oras~=0.1.26 not satisfied by version 0.2.1
```
