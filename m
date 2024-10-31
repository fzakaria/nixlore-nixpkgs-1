From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Compress squashfs with zstd 19
Date: Thu, 31 Oct 2024 11:01:19 +0000
Message-ID: <338652.c2449583522@nixpkgs.nixlore.dev>
In-Reply-To: <338652@nixpkgs.nixlore.dev>
References: <338652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338652#issuecomment-2449583522
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change most likely made the Plasma 6 ISO on release-24.05 exceed the output size limitation.

https://hydra.nixos.org/job/nixos/release-24.05/nixos.iso_plasma6.x86_64-linux

![image](https://github.com/user-attachments/assets/dc3eebe9-d958-4b4b-938c-825a25558acd)
