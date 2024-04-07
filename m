From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: inherit cudaSupport from config
Date: Sun, 07 Apr 2024 12:17:41 +0000
Message-ID: <301780.rc1554956469@nixpkgs.nixlore.dev>
In-Reply-To: <301780.patch.9e43c8b1bcce@nixpkgs.nixlore.dev>
References: <301780@nixpkgs.nixlore.dev> <301780.patch.9e43c8b1bcce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301780#discussion_r1554956469
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

> `cudatoolkit` ... proposal/example

Cf. e.g. https://github.com/NixOS/nixpkgs/blob/a92a7918e0c05d6db251eb9914f2336df828951d/pkgs/development/cuda-modules/saxpy/default.nix#L35-L43 (ignore the pre-11.4 cudatoolkit support branch)
