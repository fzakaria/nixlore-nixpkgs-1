From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove uses of now-removed nixUnstable
Date: Fri, 31 Jan 2025 13:29:01 +0000
Message-ID: <378267.rc1937324159@nixpkgs.nixlore.dev>
In-Reply-To: <378267.patch.dd5617fef7e6@nixpkgs.nixlore.dev>
References: <378267@nixpkgs.nixlore.dev> <378267.patch.dd5617fef7e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378267#discussion_r1937324159
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8 b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
> @@ -272,7 +272,7 @@ relevant configuration options.
>  Normally,
>  .Nm
>  first builds the
> -.Ql nixUnstable
> +.Ql nix

Per https://github.com/NixOS/nixpkgs/blob/167bd3e895794b6a437f1979269e3bc76abc736f/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L563
