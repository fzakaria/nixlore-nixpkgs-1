From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 17:27:13 +0000
Message-ID: <413255.c2931696232@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2931696232
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I compiled it and ran the tests, seems to work fine. Tested running basic binaries too. However I'm not able to test the library forwarding functionality as I don't (currently) have any graphical aarch64 host. I'll try to set up a VM to test it, but for now here is some feedback on just the package file :)

Thanks for the suggestions and for testing so quickly!

FWIW I think for Vulkan you should be able to run `vulkaninfo` even on headless setups, assuming you can install at least the lvp (lavapipe) driver on that system.
