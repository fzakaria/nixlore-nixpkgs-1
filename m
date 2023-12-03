From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nv-codec-headers: 12.0.16.0 -> 12.1.14.0 ;ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1;
Date: Sun, 03 Dec 2023 10:35:46 +0000
Message-ID: <271837.rc1413044170@nixpkgs.nixlore.dev>
In-Reply-To: <271837.rc1413041120@nixpkgs.nixlore.dev>
References: <271837@nixpkgs.nixlore.dev> <271837.rc1413041120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271837#discussion_r1413044170
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nv-codec-headers/12_x.nix b/pkgs/development/libraries/nv-codec-headers/12_x.nix
> @@ -5,12 +5,12 @@
> [...]
> -  version = "12.0.16.0";
> +  version = "12.1.14.0";
>  
>    src = fetchgit {
>      url = "https://git.videolan.org/git/ffmpeg/nv-codec-headers.git";
>      rev = "n${version}";
> -    sha256 = "sha256-8YZU9pb0kzat0JBVEotaZUkNicQvLNIrIyPU9KTTjwg=";
> +    sha256 = "sha256-WJYuFmMGSW+B32LwE7oXv/IeTln6TNEeXSkquHh85Go=";

Done.
