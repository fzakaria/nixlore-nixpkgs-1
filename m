From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: revert install script to fix regression for certain firmware
Date: Sun, 25 May 2025 16:12:52 +0000
Message-ID: <410687.c2907920404@nixpkgs.nixlore.dev>
In-Reply-To: <410687@nixpkgs.nixlore.dev>
References: <410687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410687#issuecomment-2907920404
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bisected the bad commit is [95030d7](https://github.com/NixOS/nixpkgs/commit/95030d7eb31bcba8b01a0d05673e4a508bdc7017)

Okay @phanirithvij, assuming you haven't reverted this commit, what happens when you do a rebuild boot/switch? 

Do you not see Limine in your BIOS boot menu at all?
