From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma5: Authentication is required to suspend the system
Date: Mon, 05 May 2025 16:11:30 +0000
Message-ID: <402597.c2851505619@nixpkgs.nixlore.dev>
In-Reply-To: <402597@nixpkgs.nixlore.dev>
References: <402597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402597#issuecomment-2851505619
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, I use the open source one, but I also use as originally recommended in https://discourse.nixos.org/t/nvidia-freezes-sometimes/63089/2
```
  hardware.nvidia.powerManagement.enable = true;
  hardware.nvidia.powerManagement.finegrained = true;
```
I'll try to disable it back and see if it helps.
