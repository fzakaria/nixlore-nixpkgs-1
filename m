From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appimage: init
Date: Sun, 31 Mar 2024 15:00:13 +0000
Message-ID: <295452.rc1545710934@nixpkgs.nixlore.dev>
In-Reply-To: <295452.patch.f1019f971971@nixpkgs.nixlore.dev>
References: <295452@nixpkgs.nixlore.dev> <295452.patch.f1019f971971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295452#discussion_r1545710934
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -87,6 +87,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - [transfer-sh](https://github.com/dutchcoders/transfer.sh), a tool that supports easy and fast file sharing from the command-line. Available as [services.transfer-sh](#opt-services.transfer-sh.enable).
>  
> +- [AppImage](https://appimage.org/), a tool that supports running AppImages on NixOS. Available as [programs.appimage](#opt-programs.appimage.enable).

This is a bit weird as it suggests this is somehow new and doesn't name the wrapper script (appimage-run). I'd rather announce the binfmt option; it's the star of the show I think.
