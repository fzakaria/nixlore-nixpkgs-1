From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc-bin: init at 3.0.20
Date: Wed, 28 Feb 2024 23:34:37 +0000
Message-ID: <291405.rc1506799582@nixpkgs.nixlore.dev>
In-Reply-To: <291405.rc1506778065@nixpkgs.nixlore.dev>
References: <291405@nixpkgs.nixlore.dev> <291405.rc1506778065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291405#discussion_r1506799582
X-GitHub-Login: AndersonTorres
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

Since I am not a Darwin user, and  I don't know anyone interested, I am putting this package to adoption.
