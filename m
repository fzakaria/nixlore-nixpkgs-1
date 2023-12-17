From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] bcachefs in NixOS
Date: Sun, 17 Dec 2023 15:47:11 +0000
Message-ID: <269580.c1859206856@nixpkgs.nixlore.dev>
In-Reply-To: <269580@nixpkgs.nixlore.dev>
References: <269580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269580#issuecomment-1859206856
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should just reflow the patches?

From what the log tells me, it's the same issue we usually have with this kernel.
Kent's repo is using a commit that has (now) been included in copy nix is using, and we're having a conflict because they're both the same patch.
I have absolutely no idea how to fix this in nixpkgs, other than reverting to just using Kent's kernel without patching the nix kernel.
Furthermore, this is one of the *strongest* reasons why I wanted to just get us on ``linux_testing`` ASAP.
