From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: 1.2.3 -> 1.3.0
Date: Sun, 01 Sep 2024 16:22:26 +0000
Message-ID: <337324.rc1740157070@nixpkgs.nixlore.dev>
In-Reply-To: <337324.patch.49f22b076d68@nixpkgs.nixlore.dev>
References: <337324@nixpkgs.nixlore.dev> <337324.patch.49f22b076d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337324#discussion_r1740157070
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
> @@ -33,49 +33,56 @@
>    alsa-lib,
>    makeDesktopItem,
>    copyDesktopItems,
> +  fetchpatch,

This is not needed, right?
