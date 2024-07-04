From: "WizardUli" <WizardUli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_prusa-slicer_2.7.4_=E2=86=92_2.8.0?=
Date: Thu, 04 Jul 2024 16:48:08 +0000
Message-ID: <322910.c2209341179@nixpkgs.nixlore.dev>
In-Reply-To: <322910@nixpkgs.nixlore.dev>
References: <322910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322910#issuecomment-2209341179
X-GitHub-Login: WizardUli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 👀 A big issue they did was they've stopped releasing tarballs so now the only way that it can be packaged is via the AppImage, and there's some complications in the mix now they they also include WebKit in the software.

WTF? What does *pre-built binary tarballs* have to do with prusa-slicer in nixpkgs?
prusa-slicer in nixpkgs is being build from source code fetched directly via `fetchFromGitHub` **as it should**!
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/prusa-slicer/default.nix
