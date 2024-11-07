From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Thu, 07 Nov 2024 12:11:51 +0000
Message-ID: <306767.c2462081463@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2462081463
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu I was thinking a little bit about your answer and I realized that maybe you didn't see that this package can't work on its own and still requires the user to provide the actual game's ROM (which contains all the copyrighted data and artwork)

As for emulators, we don't provide the ROMs, nor any links to download one.

The 3 other Nintendo 64 decompilated games already present in Nixpkgs have the same requirement.

People are expected to own the cartridge and extract the ROM themselves.

Here's mine:

![PXL_20241107_120805711.jpg](https://github.com/user-attachments/assets/5f1858ad-616d-4631-ae94-d327a0fa6075)
