From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Added update script
Date: Thu, 07 Dec 2023 16:39:03 +0000
Message-ID: <272645.rc1419262917@nixpkgs.nixlore.dev>
In-Reply-To: <272645.rc1419253027@nixpkgs.nixlore.dev>
References: <272645@nixpkgs.nixlore.dev> <272645.rc1419253027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272645#discussion_r1419262917
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,17 +1,18 @@
> [...]
> -    version = "6.40.0";
> -    version-aarch64 = "6.40.0";
> -    url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop/signal-desktop_${version}_amd64.deb";
> -    url-aarch64 = "https://github.com/0mniteck/Signal-Desktop-Mobian/raw/${version-aarch64}/builds/release/signal-desktop_${version-aarch64}_arm64.deb";
> -    hash = "sha256-vyXHlycPSyEyv938IKzGM6pdERHHerx2CLY/U+WMrH4=";
> -    hash-aarch64 = "sha256-3Pi0c+CGcJR1M4ll51m+B5PmGIcIjjlc0qa9b8rkMeU=";
> +    x64-linux_version = "6.40.0";
> +    aarch64-osx_version = "6.40.0";

Sorry, I was confused I'll change it
