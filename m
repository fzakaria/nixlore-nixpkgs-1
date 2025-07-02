From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sideband: init at 1.6.1
Date: Wed, 02 Jul 2025 06:33:47 +0000
Message-ID: <421656.rc2179233808@nixpkgs.nixlore.dev>
In-Reply-To: <421656.patch.0e9a2985d118@nixpkgs.nixlore.dev>
References: <421656@nixpkgs.nixlore.dev> <421656.patch.0e9a2985d118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421656#discussion_r2179233808
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffpyplayer/default.nix b/pkgs/development/python-modules/ffpyplayer/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ffmpeg_6
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python binding for the FFmpeg library for playing and writing media files";
> +    homepage = "https://matham.github.io/ffpyplayer/index.html";
> +    license = licenses.lgpl3Only;
> +  };

```suggestion
  meta = {
    description = "Python binding for the FFmpeg library for playing and writing media files";
    homepage = "https://matham.github.io/ffpyplayer/index.html";
    license = lib.licenses.lgpl3Only;
  };
```
