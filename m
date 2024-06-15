From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] ungoogled-chromium: 125.0.6422.141-1 -> 126.0.6478.55-1
Date: Sat, 15 Jun 2024 13:52:46 +0000
Message-ID: <319949.c2169688910@nixpkgs.nixlore.dev>
In-Reply-To: <319949@nixpkgs.nixlore.dev>
References: <319949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319949#issuecomment-2169688910
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 319949` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox

~~~shell
# git describe --abbrev=40
24.05-pre-80303-ged7180a44d4e73bb7a65eaf56c83ba9fe376338d
# nix-build nixos/tests/chromium.nix -A ungoogled
/nix/store/09787p2rb8zar7pa5s3ai6dq362a2rxd-vm-test-run-chromium-ungoogled
~~~
