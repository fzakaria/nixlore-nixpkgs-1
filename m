From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-studio-for-platform: init at 2023.2.1.20
Date: Tue, 25 Jun 2024 15:11:16 +0000
Message-ID: <278361.rc1653016703@nixpkgs.nixlore.dev>
In-Reply-To: <278361.patch.67c596322322@nixpkgs.nixlore.dev>
References: <278361@nixpkgs.nixlore.dev> <278361.patch.67c596322322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278361#discussion_r1653016703
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
> @@ -0,0 +1,195 @@
> [...]
> +    src = fetchurl {
> +      url = "https://dl.google.com/android/asfp/${filename}";
> +      sha256 = sha256Hash;
> +    };
> +
> +    nativeBuildInputs = [
> +      dpkg
> +      unzip

Unzip here unnecessary?
