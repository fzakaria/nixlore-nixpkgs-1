From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mpvScripts.{blacklistExtensions,_seekTo}:_unsta?= =?utf-8?q?ble-2022-10-02_=E2=86=92_2023-11-25?=
Date: Sun, 10 Dec 2023 02:22:08 +0000
Message-ID: <272108.rc1421672646@nixpkgs.nixlore.dev>
In-Reply-To: <272108.patch.941397c1b141@nixpkgs.nixlore.dev>
References: <272108@nixpkgs.nixlore.dev> <272108.patch.941397c1b141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272108#discussion_r1421672646
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
> @@ -33,13 +58,7 @@ in
> [...]
> -
> -  blacklistExtensions = {
> -    meta.description = "Automatically remove playlist entries based on their extension.";
> -    outputHash = "sha256-qw9lz8ofmvvh23F9aWLxiU4YofY+YflRETu+nxMhvVE=";
> -  };
> +  seekTo.meta.description = "Mpv script for seeking to a specific position";
> +  blacklistExtensions.meta.description =
> +    "Automatically remove playlist entries based on their extension.";

was `outputHash` never needed?
