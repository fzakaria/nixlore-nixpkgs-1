From: "someoneignorable" <someoneignorable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing gives SQUASHFS error
Date: Mon, 12 May 2025 13:18:03 +0000
Message-ID: <406450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406450
X-GitHub-Login: someoneignorable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am attempting to install nixos. However, while trying to do so, I end up with a blank screen with a underscore flashing on my screen after NixOS Stage 2. After screen recording the verbose messages on the screen, there are many squashfs errors such as SQUASHFS error: Unable to read fragment cache entry [random string]. 

I read on another thread that I need to create a custom ISO with boot.initrd.availableKernelModules = ["onboard_usb_hub"] but I don't know how with no sources of information regarding how to do it.

Please help

https://github.com/user-attachments/assets/07845e3a-3d25-4ceb-8a9f-f510ebf97146

---
GitHub: https://github.com/NixOS/nixpkgs/issues/406450
