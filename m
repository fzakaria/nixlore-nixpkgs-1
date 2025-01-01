From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: suffix PATH rather than prefix
Date: Wed, 01 Jan 2025 19:59:11 +0000
Message-ID: <370022.c2567128491@nixpkgs.nixlore.dev>
In-Reply-To: <370022@nixpkgs.nixlore.dev>
References: <370022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370022#issuecomment-2567128491
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference:

```
(nixpkgs-review.override { nix = pkgs.foo; })
```
