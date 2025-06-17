From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: restore local sudo functionality
Date: Tue, 17 Jun 2025 18:22:01 +0000
Message-ID: <416616.rc2152898442@nixpkgs.nixlore.dev>
In-Reply-To: <416616.rc2152893732@nixpkgs.nixlore.dev>
References: <416616@nixpkgs.nixlore.dev> <416616.rc2152893732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416616#discussion_r2152898442
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -237,7 +237,7 @@ buildHostCmd() {
>  
>  targetHostCmd() {
>      local c
> -    if [[ "${useSudo:-x}" = 1 ]]; then
> +    if [[ "${withSudo:-x}" = 1 ]]; then

I tested locally and it seems to works fine.
