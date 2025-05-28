From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastlane: 2.227.1 -> 2.227.2
Date: Wed, 28 May 2025 00:56:19 +0000
Message-ID: <410163.rc2110632749@nixpkgs.nixlore.dev>
In-Reply-To: <410163@nixpkgs.nixlore.dev>
References: <410163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410163#discussion_r2110632749
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastlane/package.nix b/pkgs/by-name/fa/fastlane/package.nix
> @@ -16,7 +16,7 @@ bundlerApp {
>      wrapProgram $out/bin/fastlane --set FASTLANE_SKIP_UPDATE_CHECK 1
>    '';
>  
> -  passthru.updateScript = bundlerUpdateScript "fastlane";
> +  passthru.updateScript = bundlerUpdateScript pname;

please revert this change
