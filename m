From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprine-bin: add wayland support
Date: Fri, 27 Sep 2024 18:42:13 +0000
Message-ID: <330909.rc1779014535@nixpkgs.nixlore.dev>
In-Reply-To: <330909.patch.1d8c6d19334c@nixpkgs.nixlore.dev>
References: <330909@nixpkgs.nixlore.dev> <330909.patch.1d8c6d19334c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330909#discussion_r1779014535
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix b/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix
> @@ -27,6 +28,10 @@ in
>    '';
>  
>    extraInstallCommands = ''
> +    source "${makeWrapper}/nix-support/setup-hook"

`wrapType2` has `nativeBuildInputs` now so use it instead. https://github.com/NixOS/nixpkgs/pull/344516
