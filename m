From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{desktop,web}: 1.11.99 -> 1.11.100
Date: Fri, 16 May 2025 23:37:08 +0000
Message-ID: <407704.rc2093772710@nixpkgs.nixlore.dev>
In-Reply-To: <407704.rc2093729911@nixpkgs.nixlore.dev>
References: <407704@nixpkgs.nixlore.dev> <407704.rc2093729911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407704#discussion_r2093772710
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
> @@ -1,7 +1,7 @@
>  {
> -  "version" = "1.11.99";
> +  "version" = "1.11.100";
>    "hashes" = {
> -    "desktopSrcHash" = "sha256-vfbCcRd2vwdH45qDpavSJksU71S3adnK6KYS4jwKUkk=";
> -    "desktopYarnHash" = "sha256-AP/qoYiOfq7Etc9TqeNjXM1nAJ1FlgzT2fPIimybeEk=";
> +    "desktopSrcHash" = "sha256-qlKZkBPWcD1eyEetCrIKsSXmodg6DYCmENfY+UT7Khc=";
> +    "desktopYarnHash" = "0sf2mlscpg2ryql0y1kqhwr1lnxw1yiqbs5xhs40v908prwl1r62";

You are right, I updated the commit.
It did build before, but the sha256 algo makes more sense here.
