From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: update the status of Intel Graphics
Date: Mon, 16 Dec 2024 13:47:59 +0000
Message-ID: <365448.rc1886846327@nixpkgs.nixlore.dev>
In-Reply-To: <365448.rc1886814695@nixpkgs.nixlore.dev>
References: <365448@nixpkgs.nixlore.dev> <365448.rc1886814695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365448#discussion_r1886846327
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
> @@ -116,48 +116,37 @@ using lightdm for a user `alice`:
> [...]
> -example, it doesn't support Glamor) and the package hasn't been
> -officially updated since 2015.
> -
> -The results vary depending on the hardware, so you may have to try both
> -drivers. Use the option
> -[](#opt-services.xserver.videoDrivers)
> -to set one. The recommended configuration for modern systems is:
> +maintained, however it still lacks Vsync and may perform worse in some cases

My point is, the DDX itself doing vsync is basically always suboptimal, so we should be telling people to use a compositor, and this wording makes it sound like you just can't have vsync, even with one.
