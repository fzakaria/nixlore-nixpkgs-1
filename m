From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iso-image: can't nixos-rebuild switch. Failed to install bootloader
Date: Thu, 17 Oct 2024 09:11:09 +0000
Message-ID: <344535.c2418989768@nixpkgs.nixlore.dev>
In-Reply-To: <344535@nixpkgs.nixlore.dev>
References: <344535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344535#issuecomment-2418989768
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps `nixos-rebuild`'s the `boot` operation could be stubbed with a warning in ISO images and the like.
