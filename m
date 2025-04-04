From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Fri, 04 Apr 2025 07:37:21 +0000
Message-ID: <393287.c2777823733@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2777823733
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phip1611 - thank you, that's really helpful. I did find that issue earlier when I was seeing if there were any multiboot2+uefi related issues already - and it led me to find the `CONFIG_EFI_SET_VIRTUAL_ADDRESS_MAP` Kconfig setting in Xen which I'm going to try and enable and see if that helps. Thanks for the suggestion!
