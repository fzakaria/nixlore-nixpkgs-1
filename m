From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] ungoogled-chromium: 126.0.6478.114-1 -> 126.0.6478.126-1
Date: Wed, 26 Jun 2024 23:11:10 +0000
Message-ID: <322640.c2192767658@nixpkgs.nixlore.dev>
In-Reply-To: <322640@nixpkgs.nixlore.dev>
References: <322640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322640#issuecomment-2192767658
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 322640` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox

~~~
# git describe --abbrev=40
24.05-1414-ga67ad0452b1ecd013ed3c0e2d4a50cabca396db7
# nix-build nixos/tests/chromium.nix -A ungoogled
/nix/store/mrxf7jjdknw0ybg44x6kwd67mcsjczzb-vm-test-run-chromium-ungoogled
~~~
