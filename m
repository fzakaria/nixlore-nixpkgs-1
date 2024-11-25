From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyocera-3500-4500: fix broken download URL
Date: Mon, 25 Nov 2024 08:56:05 +0000
Message-ID: <358536.rc1856167298@nixpkgs.nixlore.dev>
In-Reply-To: <358536.rc1856079362@nixpkgs.nixlore.dev>
References: <358536@nixpkgs.nixlore.dev> <358536.rc1856079362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358536#discussion_r1856167298
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix b/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix
> @@ -22,18 +22,29 @@ stdenv.mkDerivation rec {
> [...]
>      # Steps to find the release download URL:
>      # 1. Go to https://www.kyoceradocumentsolutions.us/en/support/downloads.html
>      # 2. Search for printer model, e.g. "TASKalfa 6053ci"
>      # 3. Locate e.g. "Linux Print Driver (9.3)" in the list
>      urls = [
> -      "https://dam.kyoceradocumentsolutions.com/content/dam/gdam_dc/dc_global/executables/driver/product_085/KyoceraLinuxPackages-${date}.tar.gz"
> +      "https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/MA_PA_4500ci_Linux_gz.download.gz"
> +      "https://web.archive.org/web/20241123173620/https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/MA_PA_4500ci_Linux_gz.download.gz"

I think having the canonical url first is better, since it is more "trustworthy" ? if we have the permalink first would never fallback to the "correct" one?
