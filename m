From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: drop dependency on git
Date: Tue, 07 Jan 2025 16:08:50 +0000
Message-ID: <371835.rc1905690539@nixpkgs.nixlore.dev>
In-Reply-To: <371835.patch.cb4072b1842e@nixpkgs.nixlore.dev>
References: <371835@nixpkgs.nixlore.dev> <371835.patch.cb4072b1842e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371835#discussion_r1905690539
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.sh b/pkgs/by-name/ni/nixos-option/nixos-option.sh
> @@ -66,18 +94,17 @@ if [[ -z "$flake" ]] && [[ -e /etc/nixos/flake.nix ]] && [[ "$no_flake" == "fals
>  fi
>  
>  if [[ -n "$flake" ]]; then
> -  echo >&2 "[WARN] Flake support in nixos-option is experimental and has known issues."

@thiagokokada what other known issues, do we have? This now works for me.
