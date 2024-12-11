From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Wed, 11 Dec 2024 15:27:40 +0000
Message-ID: <361006.c2536312892@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2536312892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you happen to have sandboxing disabled or anything like that maybe?

Absolutely not. That is fully unsupported on x86_64-linux.

> Either nixos-24.11 changed the default file limits somehow that now paperless always triggers the limit (during build and in normal service).


I am not aware of anything like that.

> In particular, this means that if there is a bug in the paperless package, the bug was there in 24.05 already but only surfaced now.

I mean we already disabled pytest-xdist due to bugs...
