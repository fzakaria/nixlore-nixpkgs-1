From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 16:18:17 +0000
Message-ID: <372979.rc1995865782@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.c581c71cb8a1@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.c581c71cb8a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995865782
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0020-install-unit_file_exists_full-follow-symlinks.patch b/pkgs/os-specific/linux/systemd/0020-install-unit_file_exists_full-follow-symlinks.patch
> @@ -0,0 +1,25 @@
> +From 7be486fb25dc4ea212cb17f6a3f4a434a557b0d9 Mon Sep 17 00:00:00 2001
> +From: Marie Ramlow <me@nycode.dev>
> +Date: Fri, 10 Jan 2025 15:51:33 +0100
> +Subject: [PATCH] install: unit_file_exists_full: follow symlinks
> +

The commit introducing this patch says:

> systemd doesn't follow symlinks when checking for a packaged `sshd@.service` unit
