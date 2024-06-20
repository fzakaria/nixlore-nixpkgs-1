From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: Add option for middle click scroll
Date: Thu, 20 Jun 2024 15:05:13 +0000
Message-ID: <320979.rc1647736468@nixpkgs.nixlore.dev>
In-Reply-To: <320979.rc1646694041@nixpkgs.nixlore.dev>
References: <320979@nixpkgs.nixlore.dev> <320979.rc1646694041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320979#discussion_r1647736468
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -16,6 +16,7 @@
>    pnpm,
>    nodejs,
>    withTTS ? true,
> +  withMiddleClickScroll ? false,

ah TIL. thanks!
