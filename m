From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Fri, 05 Sep 2025 16:38:38 +0000
Message-ID: <414394.c3258990062@nixpkgs.nixlore.dev>
In-Reply-To: <414394@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#issuecomment-3258990062
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be working! Turns out rEFInd is UEFI only and neither is `efibootmgr`, so it couldn't be installed on a BIOS system. And virt-manager by default creates BIOS VMs, so creating UEFI VMs specifically worked.


https://github.com/user-attachments/assets/9ff999c9-1c66-4299-85c5-f22a23b10c47
