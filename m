From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lttng-ust: 2.13.8 -> 2.13.9, modernize
Date: Tue, 03 Jun 2025 06:24:31 +0000
Message-ID: <413294.r2890844648@nixpkgs.nixlore.dev>
In-Reply-To: <413294@nixpkgs.nixlore.dev>
References: <413294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413294#pullrequestreview-2890844648
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice work! Good to see hardening re-enabled, testing done, and overall much stricter build checks! Currently `glibc-nolibgcc-armv7l-unknown-linux-gnueabihf` fails on cross on staging, but picking this to master and then building, everything does work. Well done!Thank you for the contribution, your patience, and another package that has reached 2025 quality.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
