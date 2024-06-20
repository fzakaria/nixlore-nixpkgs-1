From: "happenslol" <happenslol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: Add option for middle click scroll
Date: Thu, 20 Jun 2024 11:29:51 +0000
Message-ID: <320979.rc1647426968@nixpkgs.nixlore.dev>
In-Reply-To: <320979.rc1646694041@nixpkgs.nixlore.dev>
References: <320979@nixpkgs.nixlore.dev> <320979.rc1646694041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320979#discussion_r1647426968
X-GitHub-Login: happenslol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -16,6 +16,7 @@
>    pnpm,
>    nodejs,
>    withTTS ? true,
> +  withMiddleClickScroll ? false,

This disables middle click pasting from what I can see, and I'm sure some people rely on that
