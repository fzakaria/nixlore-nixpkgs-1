From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.1.7 -> 8.1.8
Date: Tue, 11 Mar 2025 07:04:29 +0000
Message-ID: <381664.c2712896791@nixpkgs.nixlore.dev>
In-Reply-To: <381664@nixpkgs.nixlore.dev>
References: <381664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381664#issuecomment-2712896791
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this causes a breakage:
  https://github.com/click-contrib/click-option-group/issues/65
  https://hydra.nixos.org/build/291681568
