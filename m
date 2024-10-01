From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespeed-{go,rust},nixos/librespeed: init
Date: Tue, 01 Oct 2024 13:21:34 +0000
Message-ID: <345505.c2385822376@nixpkgs.nixlore.dev>
In-Reply-To: <345505@nixpkgs.nixlore.dev>
References: <345505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345505#issuecomment-2385822376
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I did some testing on multiple hosts with essentially the same results as before.

However, I noticed that when I use the frontend of one of your librespeed servers to test against the backend that is located on the same server, e.g. [a209.speedtest.wobcom.de](https://a209.speedtest.wobcom.de/librespeed/) with BER1 selected, I encounter the same issue where the reported speed is half of my actual link capacity. Testing against BER1 on [speedtest.wobcom.de](https://speedtest.wobcom.de/librespeed/) yields correct results.
