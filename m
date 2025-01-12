From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Sun, 12 Jan 2025 17:44:01 +0000
Message-ID: <373201.rc1912500283@nixpkgs.nixlore.dev>
In-Reply-To: <373201.patch.d6215d0a6046@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.patch.d6215d0a6046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1912500283
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -604,6 +621,8 @@ getVersion() {
>  }
>  
>  
> +getNixpkgsPath

this function should be ran at least before the first use of `$nixpkgsPath`. Consider moving this and the function itself at least before the first use in line 492
