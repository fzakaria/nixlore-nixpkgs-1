From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-suite: mark as broken
Date: Mon, 25 Mar 2024 12:12:38 +0000
Message-ID: <298862.rc1537490196@nixpkgs.nixlore.dev>
In-Reply-To: <298862.patch.2beb7de23e38@nixpkgs.nixlore.dev>
References: <298862@nixpkgs.nixlore.dev> <298862.patch.2beb7de23e38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298862#discussion_r1537490196
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/trezor-suite/default.nix b/pkgs/applications/blockchains/trezor-suite/default.nix
> @@ -53,6 +53,10 @@ appimageTools.wrapType2 rec {
>    '';
>  
>    meta = with lib; {
> +    # this application does not perform its core functionality.
> +    # ref: https://github.com/NixOS/nixpkgs/issues/281975
> +    broken = true;

I saw the discussion in #281975. Is the package only broken for you or is it also the case for @prusnak, the package maintainer?
