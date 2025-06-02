From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 17:08:11 +0000
Message-ID: <413255.r2888935003@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#pullrequestreview-2888935003
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I compiled it and ran the tests, seems to work fine. Tested running basic binaries too. However I'm not able to test the library forwarding functionality as I don't (currently) have any graphical aarch64 host. I'll try to set up a VM to test it, but for now here is some feedback on just the package file :)
