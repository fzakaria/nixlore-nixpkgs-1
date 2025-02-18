From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Tue, 18 Feb 2025 18:18:41 +0000
Message-ID: <334984.c2666525976@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#issuecomment-2666525976
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Web Type Wallpapers work for me. **However**, I had a similar problem yesterday. For me, it wasn't complaining about QtMultimedia not being available, but Qt and QtMultimedia having a version mismatch. My guess is that those two dependencies are passed down from kdePackages when this derivation is called by callPackage in pkgs/kde/default.nix. Seems like that version mismatch is now fixed.

For reference, Steam Workshop ID is 838289251
![image](https://github.com/user-attachments/assets/ef8158bd-f0fe-40bb-874f-a179fda496a5)
