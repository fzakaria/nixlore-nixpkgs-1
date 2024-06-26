From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] ungoogled-chromium: 126.0.6478.114-1 -> 126.0.6478.126-1
Date: Wed, 26 Jun 2024 23:24:23 +0000
Message-ID: <322637.c2192779736@nixpkgs.nixlore.dev>
In-Reply-To: <322637@nixpkgs.nixlore.dev>
References: <322637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322637#issuecomment-2192779736
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 322637` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox

~~~shell
# git describe --abbrev=40
23.11-6768-g8f1ca02fb2097f3e724f8cf6057ddbbdefa7c6cc
# nix-build nixos/tests/chromium.nix -A ungoogled
/nix/store/wmcy00yx709c3iwcxj3dbfaggf3vz23m-vm-test-run-chromium-ungoogled
~~~
