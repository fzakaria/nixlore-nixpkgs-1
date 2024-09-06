From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_installer_&_nixos-generate-config_don=E2=80=99t_work_?= =?utf-8?q?with_QEMU_vIOMMU?=
Date: Fri, 06 Sep 2024 13:14:00 +0000
Message-ID: <340086.c2334030079@nixpkgs.nixlore.dev>
In-Reply-To: <340086@nixpkgs.nixlore.dev>
References: <340086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340086#issuecomment-2334030079
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just discovered that nixos-generate-config also refers to https://github.com/NixOS/nixpkgs/blob/671844dcef9cdb5a77574bf9289b58f01d238b4d/nixos/modules/profiles/qemu-guest.nix when detecting QEMU, meaning that should be sufficient to add the module there as well. However, I’m unsure if this is sensible given this profile is used in a lot of places.
