From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Mon, 11 Nov 2024 01:02:09 +0000
Message-ID: <354396.rc1835841559@nixpkgs.nixlore.dev>
In-Reply-To: <354396.patch.1628b4a4e654@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev> <354396.patch.1628b4a4e654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#discussion_r1835841559
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffmpeg-livepeer/package.nix b/pkgs/by-name/ff/ffmpeg-livepeer/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ffmpeg_7-full,
> +  lib,
> +  fetchFromGitHub,
> +  apple-sdk_11,
> +}:
> +
> +let
> +  version = "7.0.1";

Since you're building off an untagged branch, the convention would be to add a `-unstable-` and then the date in ISO 8601 format suffix to the base version.

```suggestion
  version = "7.0.1-unstable-2024-07-10";
```
