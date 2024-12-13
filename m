From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud30: 30.0.2 -> 30.0.4
Date: Fri, 13 Dec 2024 11:47:56 +0000
Message-ID: <364566.c2541271383@nixpkgs.nixlore.dev>
In-Reply-To: <364566@nixpkgs.nixlore.dev>
References: <364566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364566#issuecomment-2541271383
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to test this as well, more coverage in actual environments is always good here. Perhaps this evening.

Thanks a lot :)



> Also, why didn't you update nextcloud28?

Done !



> Also, do note that the package itself is super boring: it's basically PHP code copied into an out-path with meta attached to it (and patches from time to time). So for testing, you want to run the test-suite at the very least.

Sure, all the tests pass except one: `vm-test-run-nextcloud-with-postgresql-and-redis28`, which is also failing on `master`.
