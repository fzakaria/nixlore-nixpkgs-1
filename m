From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: update the status of Intel Graphics
Date: Mon, 16 Dec 2024 13:56:05 +0000
Message-ID: <365448.rc1886861613@nixpkgs.nixlore.dev>
In-Reply-To: <365448.rc1886815311@nixpkgs.nixlore.dev>
References: <365448@nixpkgs.nixlore.dev> <365448.rc1886815311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365448#discussion_r1886861613
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
> @@ -116,48 +116,37 @@ using lightdm for a user `alice`:
> [...]
> +available in an upcoming X.org release), So, without using a compositor (for
> +example, see [](#opt-services.picom.enable)) you will experience screen
> +tearing.
> +:::
>  
> -If you experience screen tearing no matter what, this configuration was
> -reported to resolve the issue:
> +There also used to be a second driver, `intel` (provided by the

We can't remove `videoDrivers` because Nvidia, but we can remove the Intel DDX and the option value (and probably same for amdgpu, which is also very not recommended).
