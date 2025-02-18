From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Tue, 18 Feb 2025 16:25:46 +0000
Message-ID: <334984.c2666216933@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#issuecomment-2666216933
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm trying the version that is on nixpkgs-unstable-small, and while it works for standard wallpapers, it seemingly has issues with wallpapers that are a web wallpaper or video wallpaper.
![image](https://github.com/user-attachments/assets/185ce63d-069c-4da8-a2cb-043ada08eabb)
![image](https://github.com/user-attachments/assets/ae97f92e-7214-40ae-91a5-05dbfcf635f6)

For reference, I added the nixpkgs-small source to my flake.nix, and then installed it in my packages section of one of my nix files using this:
``(inputs.nixpkgs-small.legacyPackages.${system}.kdePackages.wallpaper-engine-plugin)``

I will probably wait until it's in nixpkgs-unstable before reporting if it works fully or not though.
