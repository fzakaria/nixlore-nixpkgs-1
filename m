From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update archipelago
Date: Mon, 14 Jul 2025 03:33:07 +0000
Message-ID: <424980.rc2203786509@nixpkgs.nixlore.dev>
In-Reply-To: <424980.patch.5bfca71fd2b3@nixpkgs.nixlore.dev>
References: <424980@nixpkgs.nixlore.dev> <424980.patch.5bfca71fd2b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424980#discussion_r2203786509
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
> @@ -40,7 +40,10 @@ appimageTools.wrapType2 {
>      changelog = "https://github.com/ArchipelagoMW/Archipelago/releases/tag/${version}";
>      license = lib.licenses.mit;
>      mainProgram = "archipelago";
> -    maintainers = with lib.maintainers; [ pyrox0 ];
> +    maintainers = with lib.maintainers; [
> +      pyrox0
> +      iqubic

adding yourself as a maintainer is functionality unrelated to the update and thus needs a separate commit (within this PR)
