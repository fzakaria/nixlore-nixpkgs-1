From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wtfutil: rename wtf to wtfutil
Date: Tue, 04 Mar 2025 07:42:45 +0000
Message-ID: <386150.rc1978806439@nixpkgs.nixlore.dev>
In-Reply-To: <386150.patch.9b301c5b1ba0@nixpkgs.nixlore.dev>
References: <386150@nixpkgs.nixlore.dev> <386150.patch.9b301c5b1ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386150#discussion_r1978806439
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wt/wtfutil/package.nix b/pkgs/by-name/wt/wtfutil/package.nix
> @@ -25,24 +28,37 @@ buildGoModule rec {
> [...]
>    meta = with lib; {
>      description = "Personal information dashboard for your terminal";
>      homepage = "https://wtfutil.com/";
>      changelog = "https://github.com/wtfutil/wtf/raw/v${version}/CHANGELOG.md";
>      license = licenses.mpl20;
> -    maintainers = with maintainers; [ kalbasit ];
> +    maintainers = with maintainers; [
> +      xiaoxiangmoe

Can you move this to a separate commit please?
Maintainer changes should not be mixed with other alterations of the package.
