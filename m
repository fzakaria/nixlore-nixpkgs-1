From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallust: 3.2.0 -> 3.3.0
Date: Mon, 24 Mar 2025 18:33:49 +0000
Message-ID: <392808.rc2010730960@nixpkgs.nixlore.dev>
In-Reply-To: <392808.patch.dc3389e897b2@nixpkgs.nixlore.dev>
References: <392808@nixpkgs.nixlore.dev> <392808.patch.dc3389e897b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392808#discussion_r2010730960
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wallust/package.nix b/pkgs/by-name/wa/wallust/package.nix
> @@ -8,7 +8,7 @@
>    installShellFiles,
>  }:
>  let
> -  version = "3.2.0";
> +  version = "3.3.0";

Could you move this out of let binding and use finalAttrs?
