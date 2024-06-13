From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: disabling KDE Wallet (via KDE Settings) causes Chromium/Electron Apps to freeze/crash
Date: Thu, 13 Jun 2024 20:11:25 +0000
Message-ID: <319353.c2166681773@nixpkgs.nixlore.dev>
In-Reply-To: <319353@nixpkgs.nixlore.dev>
References: <319353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319353#issuecomment-2166681773
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i removed my wrappers, and swapped from `services.xserver.desktopManager.plasma5.enable = true;` to `services.desktopManager.plasma6.enable = true;`. `rebuild boot`, and rebooted into the new Config "just to be sure".

Apparently vscode, discord and (ungoogled-)chromium do not freeze under Plasma 6. log still shows the errors, but it did not freeze like before (and if it did, it was "non-noticeable")
[discord.log](https://github.com/user-attachments/files/15828108/discord.log)
[code3.log](https://github.com/user-attachments/files/15828112/code3.log)

At the end, I don't care if that gets logged but is this considered "ok"/"intended behavior" (still showing error)?
