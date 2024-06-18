From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] ungoogled-chromium: 126.0.6478.55-1 -> 126.0.6478.61-1
Date: Tue, 18 Jun 2024 15:28:04 +0000
Message-ID: <320634.c2176385137@nixpkgs.nixlore.dev>
In-Reply-To: <320634@nixpkgs.nixlore.dev>
References: <320634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320634#issuecomment-2176385137
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 320634` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox

~~~shell
# git describe --abbrev=40
24.05-869-g647d649a2bd642a309eaf74028c14c2a93c8b906
# nix-build nixos/tests/chromium.nix -A ungoogled
/nix/store/k3qjakfq5xxajrjxqvc72j4wh2qsy8xh-vm-test-run-chromium-ungoogled
~~~
