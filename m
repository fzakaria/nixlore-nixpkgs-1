From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_6_10.nvidia_x11_legacy390: compatible with kernel <= 6.10
Date: Sun, 25 Aug 2024 19:58:11 +0000
Message-ID: <337062.c2308973811@nixpkgs.nixlore.dev>
In-Reply-To: <337062@nixpkgs.nixlore.dev>
References: <337062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337062#issuecomment-2308973811
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 337062` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

`--extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --eval local` is required to make it evaluate older drivers due to the `acceptLicense` check. Ironically it doesn't work for newer drivers.
