From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iso-image: rEFInd is not shown
Date: Mon, 17 Mar 2025 09:56:44 +0000
Message-ID: <389050.c2728855962@nixpkgs.nixlore.dev>
In-Reply-To: <389050@nixpkgs.nixlore.dev>
References: <389050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389050#issuecomment-2728855962
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I'm not saying the issue isn't happening, I'm explaining *why* it's happening. I'm pretty sure it's because grub is booting in a way that makes it act like the drive is a CD even when it's a USB.
