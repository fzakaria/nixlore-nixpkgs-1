From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] ungoogled-chromium: 131.0.6778.264-1 -> 132.0.6834.83-1
Date: Sun, 19 Jan 2025 23:51:13 +0000
Message-ID: <375115.c2601075699@nixpkgs.nixlore.dev>
In-Reply-To: <375115@nixpkgs.nixlore.dev>
References: <375115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375115#issuecomment-2601075699
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~bash
# x86-64-linux
$ nix-build -A ungoogled-chromium
/nix/store/lry6cw3cwxxm1zkc5c1j78wdz00qclqx-ungoogled-chromium-132.0.6834.83

# aarch64-linux
$ nix-build -A ungoogled-chromium
/nix/store/2jwbm9n80kvm3kyxhch769w2jnycfmhi-ungoogled-chromium-132.0.6834.83
~~~
