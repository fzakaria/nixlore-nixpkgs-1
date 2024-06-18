From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] ungoogled-chromium: 126.0.6478.55-1 -> 126.0.6478.61-1
Date: Tue, 18 Jun 2024 15:27:58 +0000
Message-ID: <320633.c2176384916@nixpkgs.nixlore.dev>
In-Reply-To: <320633@nixpkgs.nixlore.dev>
References: <320633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320633#issuecomment-2176384916
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 320633` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox

~~~shell
# git describe --abbrev=40
23.11-6701-gf0d1115bc6749a62c304280880933f2c64b2ba87
# nix-build nixos/tests/chromium.nix -A ungoogled
/nix/store/4yj4d359266llj441kjqfysxxzgiad7h-vm-test-run-chromium-ungoogled
~~~
