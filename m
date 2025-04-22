From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: fix desktop entry copy
Date: Tue, 22 Apr 2025 22:41:09 +0000
Message-ID: <399879.rc2054986524@nixpkgs.nixlore.dev>
In-Reply-To: <399879.rc2051472594@nixpkgs.nixlore.dev>
References: <399879@nixpkgs.nixlore.dev> <399879.rc2051472594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399879#discussion_r2054986524
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
> @@ -27,7 +31,6 @@ appimageTools.wrapType2 {
>      # disable creating a desktop file and icon in the home folder during runtime
>      linuxConfigFilename=$out/resources/app/build/main/linux-*.mjs
>      echo "export function registerLinuxConfig() {}" > $linuxConfigFilename
> -    substituteInPlace $out/beepertexts.desktop --replace-fail "AppRun" "beeper"

Can definitely do that as well
