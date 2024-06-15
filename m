From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] ungoogled-chromium: 125.0.6422.141-1 -> 126.0.6478.55-1
Date: Sat, 15 Jun 2024 13:52:54 +0000
Message-ID: <319948.c2169689356@nixpkgs.nixlore.dev>
In-Reply-To: <319948@nixpkgs.nixlore.dev>
References: <319948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319948#issuecomment-2169689356
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 319948` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox

~~~shell
# git describe --abbrev=40
23.11-6662-g4dd49330fd8275b666589a1234fdd9a035b5a052
# nix-build nixos/tests/chromium.nix -A ungoogled
/nix/store/i0wrsl4yli9iig1y5jmf9xs0kqznk9c4-vm-test-run-chromium-ungoogled
~~~
