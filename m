From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sync_music: init at 0.5.0
Date: Thu, 28 Dec 2023 20:28:08 +0000
Message-ID: <276515.rc1437868712@nixpkgs.nixlore.dev>
In-Reply-To: <276515.r1798396181@nixpkgs.nixlore.dev>
References: <276515@nixpkgs.nixlore.dev> <276515.r1798396181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276515#discussion_r1437868712
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sync_music/package.nix b/pkgs/by-name/sy/sync_music/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +, ffmpeg
> +, mutagen
> +}:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "sync_music";
> +  version = "0.5.0";
> +  format = "setuptools";

https://github.com/NixOS/nixpkgs/pull/254136

```suggestion
  pyproject = true;
```
