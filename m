From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Sat, 21 Sep 2024 10:02:21 +0000
Message-ID: <341219.c2365129532@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2365129532
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, what. You have `libnvidia-nvvm.so.1`, and it's complaining about `libnvidia-nvvm.so.4`, which is a different soversion. Arch has [the right one too](https://archlinux.org/packages/extra/x86_64/nvidia-utils/). Is our Nvidia packaging just busted?
