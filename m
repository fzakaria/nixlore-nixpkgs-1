From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: 21.1 -> 21.2
Date: Sun, 19 Jan 2025 01:11:23 +0000
Message-ID: <374919.rc1921306327@nixpkgs.nixlore.dev>
In-Reply-To: <374919.patch.4bbd83f6d645@nixpkgs.nixlore.dev>
References: <374919@nixpkgs.nixlore.dev> <374919.patch.4bbd83f6d645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374919#discussion_r1921306327
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -87,22 +87,18 @@ let
> [...]
>        repo  = "xbmc";
>        rev   = "${finalAttrs.version}-${finalAttrs.kodiReleaseName}";
> -      hash  = "sha256-NjId1T1cw9dl0Fx1QDsijiN1VUpuQ/EFl1kxWSESCR4=";
> +      hash  = "sha256-RdTJcq6FPerQx05dU3r8iyaorT4L7162hg5RdywsA88=";
>      };
>  
>      patches = [
>        ./no-python-lib.patch

Do we still need this patch? I see in `git blame`, the only reason it was introduced is Python 3.12 support.
Kodi builds fine without it now.
