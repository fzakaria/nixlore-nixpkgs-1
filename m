From: "TomSeestern" <TomSeestern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian fails to start on first open, second open cannot load previously made vaults
Date: Thu, 04 Jul 2024 06:59:13 +0000
Message-ID: <321468.c2208254925@nixpkgs.nixlore.dev>
In-Reply-To: <321468@nixpkgs.nixlore.dev>
References: <321468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321468#issuecomment-2208254925
X-GitHub-Login: TomSeestern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Faced the same issue today, turns out it was the "tray" plugin hiding the vault after startup.
It can be disabled by removing the respective entry in "\<pathToYourVault\>/.obsidian/community-plugins.json"

Also worth trying deleting the GPU cache:
https://github.com/NixOS/nixpkgs/issues/270699#issuecomment-1838088569
