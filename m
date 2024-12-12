From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 Plasma6 ISO is broken
Date: Thu, 12 Dec 2024 00:02:18 +0000
Message-ID: <363797.c2537449061@nixpkgs.nixlore.dev>
In-Reply-To: <363797@nixpkgs.nixlore.dev>
References: <363797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363797#issuecomment-2537449061
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested the plasma 24.11 iso you linked in virt-manager QEMU. Did not boot first time for me. 
Got the boot menu, initial stage 1 outputs then stuck on black screen indefinitely.

Stopped the VM then started it again with no changes made and it booted completely fine. And every time after that too.
Note i did not give the VM any persistent storage, just the read only ISO. 

This was the last output of the failed boot, however the exact same messages also appear on the successful boot so likely not related. 
![image](https://github.com/user-attachments/assets/f972b321-0476-464f-a49a-4597d02f0865)
