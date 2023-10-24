From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined: re-add ZFS to release-combined
Date: Tue, 24 Oct 2023 15:29:45 +0000
Message-ID: <263159.rc1370412635@nixpkgs.nixlore.dev>
In-Reply-To: <263159.patch.43487a4f8083@nixpkgs.nixlore.dev>
References: <263159@nixpkgs.nixlore.dev> <263159.patch.43487a4f8083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263159#discussion_r1370412635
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

why only x86? we should aim to make this work on all of our fully supported systems, e.g. aarch64-linux too IMHO.
