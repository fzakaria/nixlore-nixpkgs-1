From: "mattiascockburn" <mattiascockburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zarf: 0.41.0 -> 0.54.0
Date: Thu, 08 May 2025 09:14:17 +0000
Message-ID: <405077.rc2079252427@nixpkgs.nixlore.dev>
In-Reply-To: <405077.rc2078647107@nixpkgs.nixlore.dev>
References: <405077@nixpkgs.nixlore.dev> <405077.rc2078647107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405077#discussion_r2079252427
X-GitHub-Login: mattiascockburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
> @@ -53,7 +53,7 @@ buildGoModule rec {
>    meta = with lib; {
>      description = "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
>      mainProgram = "zarf";
> -    homepage = "https://github.com/defenseunicorns/zarf.git";
> +    homepage = "https://github.com/zarf-dev/zarf.git";

Thank you for the hint. I adapted the attribute accordingly.
