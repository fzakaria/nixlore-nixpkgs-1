From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nixos-test-driver: fix ruff check
Date: Thu, 23 May 2024 13:10:32 +0000
Message-ID: <313974.c2127073548@nixpkgs.nixlore.dev>
In-Reply-To: <313974@nixpkgs.nixlore.dev>
References: <313974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313974#issuecomment-2127073548
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This build failure had not been caught by `nixpkgs-review`.

I think it is worth investigating the root issue as a test procedure failure. If the test process is not fixed, this failure may happen again.

I guess [without checking, heh] that the test that tests `nixos-test-driver` might be at fault. And it shouldn't rely on `nixos-test-driver` and it's dependencies. Such that, it won't break together. I'm not pointing a specific problem here. I'm saying: There is something else wrong too.
