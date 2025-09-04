From: "MonadicMike" <MonadicMike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Auto-resizing / auto-adjusting the guest resolution to VMware window size does not work
Date: Thu, 04 Sep 2025 11:25:40 +0000
Message-ID: <396378.c3253234105@nixpkgs.nixlore.dev>
In-Reply-To: <396378@nixpkgs.nixlore.dev>
References: <396378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396378#issuecomment-3253234105
X-GitHub-Login: MonadicMike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It started working for me after adding `services.xserver.videoDrivers = [ "vmware" ];` Also multiple monitors are working.

Nixos 25.05 and XFCE
