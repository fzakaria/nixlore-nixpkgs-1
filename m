From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: create erofs with hard-dereference flag
Date: Mon, 07 Apr 2025 11:18:38 +0000
Message-ID: <395494.rc2031025173@nixpkgs.nixlore.dev>
In-Reply-To: <395494.rc2025071891@nixpkgs.nixlore.dev>
References: <395494@nixpkgs.nixlore.dev> <395494.rc2025071891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395494#discussion_r2031025173
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -182,6 +182,7 @@ let
>            -L ${nixStoreFilesystemLabel} \
>            -U eb176051-bd15-49b7-9e6b-462e0b467019 \
>            -T 0 \

Wouldn't we achieve the same if we just didn't use the `-T` flag and instead only relied on SOURCE_DATE_EPOCH?
