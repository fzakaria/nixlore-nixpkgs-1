From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware video driver crashes loading GLX if 3D acceleration is on after upgrading to 24.11
Date: Fri, 06 Dec 2024 19:01:24 +0000
Message-ID: <362294.c2523967105@nixpkgs.nixlore.dev>
In-Reply-To: <362294@nixpkgs.nixlore.dev>
References: <362294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362294#issuecomment-2523967105
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is your host nixos? I run nixos in a VM with a Windows 11 host and have had 3D acceleration off for a while because of other issues (VM freezes, random corruption etc.) that I've always attributed to the host for one reason or another.

Can you try a newer kernel? https://github.com/torvalds/linux/tree/master/drivers/gpu/drm/vmwgfx has a number of changes since Linux 6.6.
