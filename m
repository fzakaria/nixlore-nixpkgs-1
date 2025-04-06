From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 07:31:13 +0000
Message-ID: <396168.rc2030066699@nixpkgs.nixlore.dev>
In-Reply-To: <396168.rc2030058880@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev> <396168.rc2030058880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#discussion_r2030066699
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
> @@ -15,7 +16,7 @@
>    xorg,
>    libxkbcommon,
>    libdrm,
> -  withSELinux ? false,
> +  withSELinux ? config.selinuxSupport,

I saw. I just didn't think it was worth pinging them; was going to test and drop it myself if it turns out it's extraneous (which I'll do at some point this week).
