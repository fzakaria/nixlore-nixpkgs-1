From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {amazon,sd,disk-image,openstack}-image: Fix image.filePath, image.extensions
Date: Fri, 18 Jul 2025 19:02:50 +0000
Message-ID: <409571.c3090418878@nixpkgs.nixlore.dev>
In-Reply-To: <409571@nixpkgs.nixlore.dev>
References: <409571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409571#issuecomment-3090418878
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't find any relevant tests, but @arianvp's ✅, your commit messages, and the small and sensible changes made me think this was correct.

Thanks for your trust! I agree that our images are woefully under-tested. Doing real integration testing seems to be too much effort as it would need accounts with all those providers. I think what could start with would be infrastructure to at least ensure that a given image boots on generic UEFI/mbr VMs where thats applicable. 

It's a bit paused atm due to personal priorities, but i started a bit in e.g. https://github.com/phaer/nixos-images-integration-tests if you are curious
