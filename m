From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luksroot: allow extra activation commands for complex storage layering cases
Date: Thu, 28 Mar 2024 01:45:00 +0000
Message-ID: <281895.c2024250793@nixpkgs.nixlore.dev>
In-Reply-To: <281895@nixpkgs.nixlore.dev>
References: <281895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281895#issuecomment-2024250793
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Options like these will need to be added to this assertion:

https://github.com/NixOS/nixpkgs/blob/7232f19f7fb710e3554cafaa9d8e93cff8273b59/nixos/modules/system/boot/systemd/initrd.nix#L356-L381

Which, as it happens, is because these sorts of options are intended to be deprecated *very soon* in favor of systemd initrd. That makes me hesitant to merge this at all, even if the assertion is added.
