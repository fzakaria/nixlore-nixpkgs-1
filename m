From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: fix fallout from #293302
Date: Wed, 17 Apr 2024 19:21:12 +0000
Message-ID: <304850.r2006953344@nixpkgs.nixlore.dev>
In-Reply-To: <304850@nixpkgs.nixlore.dev>
References: <304850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304850#pullrequestreview-2006953344
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for fixing my mistakes.

Mistakes made:
- Trusting kernelconfig.io, which led me to believe [PCI_P2PDMA](https://www.kernelconfig.io/CONFIG_PCI_P2PDMA) is supported since 3.10, and [NVME_TARGET_PASSTHRU](https://www.kernelconfig.io/config_nvme_target_passthru) is supported since 5.1, both of which are *very wrong*.
- Misstyping PASSTHRU as PASSTHROUGH, which, while the description, not the actual config key.
- Not testing the earliest (4.19) and latest (6.8) kernels.

I will learn from my mistakes and do better in the future. I'm sorry.
