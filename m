From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Wed, 27 Mar 2024 13:58:40 +0000
Message-ID: <299429.c2022843689@nixpkgs.nixlore.dev>
In-Reply-To: <299429@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#issuecomment-2022843689
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is still a draft due to a build issue described here: https://github.com/tiiuae/sbomnix/issues/113 and also visible in the ofborg builds, e.g. https://logs.ofborg.org/?key=nixos/nixpkgs.299429&attempt_id=ebdd044b-d059-49fc-a683-26eb8ef7c2c5:

```
error: illegal path references in fixed-output derivation '/nix/store/7rnb4w74ipg6kza3qvnkljd1ib8phjdd-source.drv'
```
