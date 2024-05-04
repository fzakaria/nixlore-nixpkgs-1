From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/intel-gpu-tools: init basic security wrapper
Date: Sat, 04 May 2024 23:22:33 +0000
Message-ID: <309052.rc1590178373@nixpkgs.nixlore.dev>
In-Reply-To: <309052.rc1590163943@nixpkgs.nixlore.dev>
References: <309052@nixpkgs.nixlore.dev> <309052.rc1590163943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309052#discussion_r1590178373
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -155,6 +155,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - [Monado](https://monado.freedesktop.org/), an open source XR runtime. Available as [services.monado](#opt-services.monado.enable).
>  
> +- [intel-gpu-tools](https://drm.pages.freedesktop.org/igt-gpu-tools), tools for development and testing of the Intel DRM driver. Available as [hardware.intel-gpu-tools](#opt-hardware.intel-gpu-tools.enable)

20.09 is the only release that further breaks it down into subsections: https://github.com/NixOS/nixpkgs/blob/a0c8b880a41471e9754b31af84e8ea52132943c2/nixos/doc/manual/release-notes/rl-2009.section.md#new-services-sec-release-2009-new-services
