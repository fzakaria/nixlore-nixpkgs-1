From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdicom: init at 1.0.5
Date: Tue, 24 Oct 2023 20:40:39 +0000
Message-ID: <263214.rc1370787572@nixpkgs.nixlore.dev>
In-Reply-To: <263214.patch.dd3f20b67e29@nixpkgs.nixlore.dev>
References: <263214@nixpkgs.nixlore.dev> <263214.patch.dd3f20b67e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263214#discussion_r1370787572
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdicom/default.nix b/pkgs/development/libraries/libdicom/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  nativeBuildInputs = [ meson ninja cmake check pkg-config ];
> +
> +  mesonFlags = [ "--buildtype release" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ImagingDataCommons/libdicom";
> +    description = "C library for reading DICOM files.";

Don't include a period at the end https://nixos.org/manual/nixpkgs/stable/#var-meta-description
