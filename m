From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sync_music: init at 0.5.0
Date: Thu, 28 Dec 2023 20:29:02 +0000
Message-ID: <276515.rc1437868969@nixpkgs.nixlore.dev>
In-Reply-To: <276515.r1798396181@nixpkgs.nixlore.dev>
References: <276515@nixpkgs.nixlore.dev> <276515.r1798396181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276515#discussion_r1437868969
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sync_music/package.nix b/pkgs/by-name/sy/sync_music/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-8vDSTaTQvdADTSxbfSxgCDsFbGPD5RtQGURv3LTwGXQ=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    python3Packages.mutagen
> +    python3Packages.pbr
> +    ffmpeg

Related to the `pyproject` recommendation above, to make it build with setuptools.
```suggestion
    python3Packages.setuptools
    ffmpeg
```
