From: "adam-paterson" <adam-paterson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode csdevkit not able to start
Date: Wed, 25 Feb 2026 15:58:21 +0000
Message-ID: <389351.c3960288070@nixpkgs.nixlore.dev>
In-Reply-To: <389351@nixpkgs.nixlore.dev>
References: <389351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389351#issuecomment-3960288070
X-GitHub-Login: adam-paterson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this is a side effect of not setting DOTNET_ROOT properly. Check that your config is setting it properly.
> 
> In my case I use `/etc/dotnet/install_location` to avoid having to restart my PC so environment vars get refreshed (but the logic/path is the exact same for DOTNET_ROOT): https://github.com/GGG-KILLER/nixos-configs/blob/b2612e5a97f2f973986707e3696199b2a3cbda24/hosts/sora/system/programs/default.nix#L10-L18 https://github.com/GGG-KILLER/nixos-configs/blob/b2612e5a97f2f973986707e3696199b2a3cbda24/hosts/sora/system/programs/default.nix#L133-L135
> 
> My relevant VSCode settings are also in there on `hosts/sora/users/ggg/vscode.nix`. Everything else is set through the UI but path-based stuff is in nix.

@GGG-KILLER thank you so much for this, fixed my issue!
