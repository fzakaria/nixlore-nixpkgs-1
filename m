From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldmud: 3.6.7 -> 3.6.8
Date: Sun, 13 Jul 2025 15:28:21 +0000
Message-ID: <424458.rc2203426986@nixpkgs.nixlore.dev>
In-Reply-To: <424458.rc2203402385@nixpkgs.nixlore.dev>
References: <424458@nixpkgs.nixlore.dev> <424458.rc2203402385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424458#discussion_r2203426986
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldmud/package.nix b/pkgs/by-name/ld/ldmud/package.nix
> @@ -26,29 +26,29 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "ldmud";
> -    repo = "ldmud";
> -    rev = version;
> -    sha256 = "sha256-PkrjP7tSZMaj61Hsn++7+CumhqFPLbf0+eAI6afP9HA=";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;

:man_facepalming: Oops, thanks for catching. I think I messed that up rebasing.

Fixed properly w/ a9b384668b8d5b0dad6d1d2317fb3e78130d7b76
