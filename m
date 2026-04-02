From: "matiasyocca" <matiasyocca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] uboot: alias board-specific raspberry pi aarch64 builds to generic build
Date: Thu, 02 Apr 2026 07:22:44 +0000
Message-ID: <396156.c4175222234@nixpkgs.nixlore.dev>
In-Reply-To: <396156@nixpkgs.nixlore.dev>
References: <396156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396156#issuecomment-4175222234
X-GitHub-Login: matiasyocca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I just saw that the initial scope of this PR was implemented by https://github.com/NixOS/nixpkgs/pull/493816 so now U-Boot builds with the generic `rpi_arm64_defconfig` config.

However, based on the conversation over there and in this PR, it might be worth it to keep the cleanup work to alias the board-specific builds to the generic one and modify the SD image definition.

Let me know if I should clean up the commits, or otherwise close the PR if it's not applicable as of now.
