From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sieve (dovecot/pigeonhole) script fails after updating
Date: Wed, 07 Feb 2024 02:42:41 +0000
Message-ID: <286859.c1931165675@nixpkgs.nixlore.dev>
In-Reply-To: <286859@nixpkgs.nixlore.dev>
References: <286859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286859#issuecomment-1931165675
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to set
```nix
services.dovecot2.sieve.extensions = [ "fileinto" ];
```
See https://github.com/NixOS/nixpkgs/pull/275031
