From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.smart-copy-paste-2: init at 0-unstable-2023-11-25
Date: Sat, 19 Oct 2024 15:39:22 +0000
Message-ID: <311388.rc1807389053@nixpkgs.nixlore.dev>
In-Reply-To: <311388.rc1804306252@nixpkgs.nixlore.dev>
References: <311388@nixpkgs.nixlore.dev> <311388.rc1804306252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311388#discussion_r1807389053
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/smart-copy-paste-2.nix b/pkgs/applications/video/mpv/scripts/smart-copy-paste-2.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  buildLua,
> +  fetchFromGitHub,
> +  unstableGitUpdater,
> +}:
> +buildLua (finalAttrs: {
> +  pname = "smart-copy-paste-2";
> +  version = "unstable-2024-05-13";

Done!
