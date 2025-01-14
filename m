From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cryptpad: fix service with nodejs 22.11 (for real)
Date: Tue, 14 Jan 2025 00:21:38 +0000
Message-ID: <372342.c2588488674@nixpkgs.nixlore.dev>
In-Reply-To: <372342@nixpkgs.nixlore.dev>
References: <372342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372342#issuecomment-2588488674
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg barfed on x86-64 linux:
> The following builds were skipped because they don't evaluate on x86_64-linux: nixos/cryptpad, nixos/cryptpad.passthru.tests

Not sure this will be of much help, but retrying...
@ofborg build nixosTests.cryptpad
