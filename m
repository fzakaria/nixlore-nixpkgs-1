From: "saygo-png" <saygo-png@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mission Center does not show GPU stats on AMD GPU
Date: Wed, 02 Jul 2025 14:05:50 +0000
Message-ID: <294143.c3028016397@nixpkgs.nixlore.dev>
In-Reply-To: <294143@nixpkgs.nixlore.dev>
References: <294143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294143#issuecomment-3028016397
X-GitHub-Login: saygo-png
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, I would be curious to see if this is happening with a non-nix version of mission-center.

I don't have a non nixos system, so i tried running it using the flatpak. The gpu info was still missing, but i'm also getting a shared lib error most likely caused by nixos. 
I tried to run the flatpak in a shell with the dependencies from the nix package but i still got the missing lib error.
Though maybe this is still an upstream issue? I thought flatpak was supposed to isolate the dependencies from the host system.

![Image](https://github.com/user-attachments/assets/74d21e83-f7cc-49cc-b89f-36c5ee4e0fb0)
