From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sun, 25 May 2025 12:05:56 +0000
Message-ID: <404864.rc2106180646@nixpkgs.nixlore.dev>
In-Reply-To: <404864.rc2094086938@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.rc2094086938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2106180646
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -427,77 +426,80 @@ lib.makeOverridable (
>          # which trips the broken symlink check. So, just skip it. We'll know if it explodes.
>          dontCheckForBrokenSymlinks = true;
>  
> -        postInstall = optionalString isModular ''

Okay, makes sense. Would be good to note this in the commit message.
