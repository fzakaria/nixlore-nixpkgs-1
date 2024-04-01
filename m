From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appimage: init
Date: Mon, 01 Apr 2024 14:57:43 +0000
Message-ID: <295452.rc1546416092@nixpkgs.nixlore.dev>
In-Reply-To: <295452.rc1545710934@nixpkgs.nixlore.dev>
References: <295452@nixpkgs.nixlore.dev> <295452.rc1545710934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295452#discussion_r1546416092
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -87,6 +87,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - [transfer-sh](https://github.com/dutchcoders/transfer.sh), a tool that supports easy and fast file sharing from the command-line. Available as [services.transfer-sh](#opt-services.transfer-sh.enable).
>  
> +- [AppImage](https://appimage.org/), a tool that supports running AppImages on NixOS. Available as [programs.appimage](#opt-programs.appimage.enable).

Does this look better now?

```markdown
- binfmt option for AppImage-run to support running [AppImage](https://appimage.org/)'s seamlessly on NixOS.. Available as [programs.appimage.binfmt](#opt-programs.appimage.binfmt).
```
