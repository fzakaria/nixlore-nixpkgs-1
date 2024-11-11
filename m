From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: Add `--with-col` to `configureFlags`
Date: Mon, 11 Nov 2024 14:01:32 +0000
Message-ID: <351862.c2468251556@nixpkgs.nixlore.dev>
In-Reply-To: <351862@nixpkgs.nixlore.dev>
References: <351862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351862#issuecomment-2468251556
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the failed `.#man-db.passthru.tests.nixos.driver` is just a build timeout.

> error: building of '/nix/store/pyvfjbcsg1wabvxwjx09231rakckzy4c-python3.12-virtualenv-20.26.6.drv^out' from .drv file timed out after 3600 seconds

See https://logs.ofborg.org/?key=nixos/nixpkgs.351862&attempt_id=9aa58cbd-ca6f-4de1-9088-3ace71eb4c0a
