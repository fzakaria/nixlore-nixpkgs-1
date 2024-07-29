From: "allout58" <allout58@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 0.8.7-beta; nixos/ersatztv init module
Date: Mon, 29 Jul 2024 00:25:09 +0000
Message-ID: <330706.rc1694384258@nixpkgs.nixlore.dev>
In-Reply-To: <330706.rc1694354992@nixpkgs.nixlore.dev>
References: <330706@nixpkgs.nixlore.dev> <330706.rc1694354992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330706#discussion_r1694384258
X-GitHub-Login: allout58
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "ErsatzTV"
> +    "ErsatzTV.Scanner"
> +  ];
> +  nugetDeps = ./nuget-deps.nix;
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
> +
> +  # ETV uses `which` to find `ffmpeg` and `ffprobe`

Unfortunately not. The only ways I could find to set it are letting it autodiscover the FFmpeg path, or setting it manually in the GUI.
