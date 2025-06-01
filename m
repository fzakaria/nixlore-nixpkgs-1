From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastlane: 2.227.1 -> 2.227.2
Date: Sun, 01 Jun 2025 21:16:10 +0000
Message-ID: <410163.rc2119595302@nixpkgs.nixlore.dev>
In-Reply-To: <410163.r2886117186@nixpkgs.nixlore.dev>
References: <410163@nixpkgs.nixlore.dev> <410163.r2886117186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410163#discussion_r2119595302
X-GitHub-Login: FliegendeWurst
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

```suggestion
  passthru.updateScript = bundlerUpdateScript "fastlane";
```
See #277994
