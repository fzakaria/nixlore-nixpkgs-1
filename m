From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.broadcom_sta: add fixes, patches for kernel 6.15, and security notices
Date: Mon, 14 Jul 2025 11:58:53 +0000
Message-ID: <421163.c3069217196@nixpkgs.nixlore.dev>
In-Reply-To: <421163@nixpkgs.nixlore.dev>
References: <421163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421163#issuecomment-3069217196
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't cause a build failure. It causes an evaluation error

no, you're right, careless wording on my part. Was mostly thinking along the lines of "a config/package which previously worked is now 'failing to build' (i.e. *not* building because of the evaluation error)" but yeah that can easily be avoided with `permittedInsecurePackages`/`allowInsecurePredicate` in a config.
