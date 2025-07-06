From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Sun, 06 Jul 2025 05:45:25 +0000
Message-ID: <421549.r2991022490@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#pullrequestreview-2991022490
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks pretty good to me, and probably the better move over what my PR did.

I'm not using libvirt for my servers as much as I used to, but I did deploy this PR to the one host where I'm still using it. As expected, I needed to fix the path in the VM configs to point at the new firmware path, since I was running this on my other PR before, but that's not really a huge deal given that the status quo is those paths getting broken all the time anyway.

Otherwise, seems to work as expected!

Reviewed-by: mjm <mjm@users.noreply.github.com>
