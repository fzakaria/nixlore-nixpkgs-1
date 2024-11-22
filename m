From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: apply ruff check suggestions
Date: Fri, 22 Nov 2024 15:03:12 +0000
Message-ID: <358150.c2493962418@nixpkgs.nixlore.dev>
In-Reply-To: <358150@nixpkgs.nixlore.dev>
References: <358150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358150#issuecomment-2493962418
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably have to inherit from nixosTests.nixos-test-driver then.

I would just reference `nixosTests.nixos-test-driver.busybox`.
