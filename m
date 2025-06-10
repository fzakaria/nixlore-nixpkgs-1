From: "12Boti" <12Boti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulkan-tools-lunarg: `vkconfig` can't find layers
Date: Tue, 10 Jun 2025 08:38:11 +0000
Message-ID: <399455.c2958203139@nixpkgs.nixlore.dev>
In-Reply-To: <399455@nixpkgs.nixlore.dev>
References: <399455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399455#issuecomment-2958203139
X-GitHub-Login: 12Boti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried setting
```nix
hardware.graphics.extraPackages = with pkgs; [ vulkan-validation-layers ];
```
instead of `systemPackages`?
