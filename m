From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] basedpyright: 1.23.1 -> 1.26.0; add misilelab to maintainers
Date: Sat, 08 Feb 2025 13:13:07 +0000
Message-ID: <371176.rc1947789586@nixpkgs.nixlore.dev>
In-Reply-To: <371176.patch.96a2377553b0@nixpkgs.nixlore.dev>
References: <371176@nixpkgs.nixlore.dev> <371176.patch.96a2377553b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371176#discussion_r1947789586
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
> @@ -99,6 +101,9 @@ buildNpmPackage rec {
>      homepage = "https://github.com/detachhead/basedpyright";
>      license = lib.licenses.mit;
>      mainProgram = "basedpyright";
> -    maintainers = with lib.maintainers; [ kiike ];
> +    maintainers = with lib.maintainers; [
> +      kiike
> +      misilelab

Ideally, this would go in a separate `basedpyright: add misilelab to maintainers`, but it's not a big deal.
