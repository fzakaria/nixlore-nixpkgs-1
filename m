From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisk2: build with btrfs and lvm2
Date: Tue, 28 Jan 2025 20:32:38 +0000
Message-ID: <371278.rc1932822021@nixpkgs.nixlore.dev>
In-Reply-To: <371278.patch.ca546889125a@nixpkgs.nixlore.dev>
References: <371278@nixpkgs.nixlore.dev> <371278.patch.ca546889125a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371278#discussion_r1932822021
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/udisks/2-default.nix b/pkgs/os-specific/linux/udisks/2-default.nix
> @@ -35,6 +35,8 @@
>    nilfs-utils,
>    ntfs3g,
>    nixosTests,
> +  libiscsi,
> +  libconfig

```suggestion
  libconfig,
```
To fix the formatter check.
