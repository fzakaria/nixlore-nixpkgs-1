From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined: re-add ZFS to release-combined
Date: Wed, 25 Oct 2023 07:56:44 +0000
Message-ID: <263159.rc1371313155@nixpkgs.nixlore.dev>
In-Reply-To: <263159.rc1370412635@nixpkgs.nixlore.dev>
References: <263159@nixpkgs.nixlore.dev> <263159.rc1370412635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263159#discussion_r1371313155
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -97,6 +97,7 @@ in rec {
>          (onSystems ["x86_64-linux"] "nixos.tests.installer.simpleUefiSystemdBoot")
>          (onSystems ["x86_64-linux"] "nixos.tests.installer.simple")
>          (onSystems ["x86_64-linux"] "nixos.tests.installer.swraid")
> +        (onSystems ["x86_64-linux"] "nixos.tests.installer.zfsroot")

We should reflect the BIOS-only reality inside of the zfsroot test.
