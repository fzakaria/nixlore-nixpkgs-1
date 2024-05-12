From: "ilya-epifanov" <ilya-epifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-ffmpeg-prebuilt: init at 0.89.0
Date: Sun, 12 May 2024 12:22:38 +0000
Message-ID: <310810.rc1597626870@nixpkgs.nixlore.dev>
In-Reply-To: <310810.rc1597425649@nixpkgs.nixlore.dev>
References: <310810@nixpkgs.nixlore.dev> <310810.rc1597425649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310810#discussion_r1597626870
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix b/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      url = "https://github.com/nwjs-ffmpeg-prebuilt/nwjs-ffmpeg-prebuilt/releases/download/${version}/${version}-linux-${bits}.zip";
> +      sha256 = hashes."${bits}";
> +    };
> +  sourceRoot = ".";
> +
> +  nativeBuildInputs = [
> +    tree unzip
> +  ];

`unzip` is actually required to unpack the sources
