From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkbin: 2024.02.22 -> 2024.10.23
Date: Wed, 15 Jan 2025 08:44:04 +0000
Message-ID: <373738.c2591957915@nixpkgs.nixlore.dev>
In-Reply-To: <373738@nixpkgs.nixlore.dev>
References: <373738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373738#issuecomment-2591957915
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @thefossguy.

Do you know what's up with the failing [pull_request_target](https://github.com/NixOS/nixpkgs/actions/runs/12768728361/job/35589701916?pr=373738) check? I'm targeting `master` here.

Here's the corresponding bump to TF-A: https://github.com/NixOS/nixpkgs/pull/373685

Should probably build it yourself, but here's the U-Boot I'm running with these in: [u-boot-rockchip.zip](https://github.com/user-attachments/files/18421218/u-boot-rockchip.zip). Edit: this is using the CM3588 device tree.
