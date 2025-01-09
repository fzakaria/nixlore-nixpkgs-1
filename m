From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.cryptpad
Date: Thu, 09 Jan 2025 11:15:54 +0000
Message-ID: <370717.c2579879700@nixpkgs.nixlore.dev>
In-Reply-To: <370717@nixpkgs.nixlore.dev>
References: <370717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370717#issuecomment-2579879700
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I double-checked hydra earlier and I hadn't actually fixed the test, which still fails on the same place.

https://github.com/NixOS/nixpkgs/pull/372342 should do it this time..
