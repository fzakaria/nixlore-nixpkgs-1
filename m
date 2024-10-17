From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.smart-copy-paste-2: init at 0-unstable-2023-11-25
Date: Thu, 17 Oct 2024 08:07:24 +0000
Message-ID: <311388.rc1804306252@nixpkgs.nixlore.dev>
In-Reply-To: <311388.patch.9405feaad98e@nixpkgs.nixlore.dev>
References: <311388@nixpkgs.nixlore.dev> <311388.patch.9405feaad98e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311388#discussion_r1804306252
X-GitHub-Login: FliegendeWurst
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

```suggestion
  version = "0-unstable-2023-11-25";
```
This is the time of the last commit.
