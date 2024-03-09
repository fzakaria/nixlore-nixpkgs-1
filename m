From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2023.07.02 -> 2024.01
Date: Sat, 09 Mar 2024 08:03:34 +0000
Message-ID: <292757.c1986787440@nixpkgs.nixlore.dev>
In-Reply-To: <292757@nixpkgs.nixlore.dev>
References: <292757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292757#issuecomment-1986787440
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I forgot to mention that since I modified the Raspberry Pi patch, I did explicitly build U-Boot v2024.01 for the Raspberry Pi 4 and boot the NixOS 23.11 arm64 ISO on it. It worked as expected. No weird logs in dmesg.
