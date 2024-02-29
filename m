From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc-bin: init at 3.0.20
Date: Thu, 29 Feb 2024 12:01:01 +0000
Message-ID: <291405.rc1507465727@nixpkgs.nixlore.dev>
In-Reply-To: <291405.rc1506778065@nixpkgs.nixlore.dev>
References: <291405@nixpkgs.nixlore.dev> <291405.rc1506778065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291405#discussion_r1507465727
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bin-macos/package.nix b/pkgs/by-name/vl/vlc-bin-macos/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Cross-platform media player and streaming server; precompiled binary for MacOS, repacked from official website";
> +    homepage = "https://www.videolan.org/vlc/";
> +    downloadPage = "https://www.videolan.org/vlc/download-macosx.html";
> +    license = lib.licenses.lgpl21Plus;
> +    maintainers = with lib.maintainers; [ ];

I'd gladly maintain it. 😃
