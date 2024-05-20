From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-primehack: 1.0.6a -> 1.0.7a
Date: Mon, 20 May 2024 20:07:45 +0000
Message-ID: <307984.rc1607220397@nixpkgs.nixlore.dev>
In-Reply-To: <307984.patch.88a101cffd9c@nixpkgs.nixlore.dev>
References: <307984@nixpkgs.nixlore.dev> <307984.patch.88a101cffd9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307984#discussion_r1607220397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/primehack.nix b/pkgs/applications/emulators/dolphin-emu/primehack.nix
> @@ -1,138 +1,164 @@
> [...]
> -    libGL
> -    pcre
> -    gettext
> -    libpthreadstubs
> +    fmt_10
> +    gtest
> +    hidapi
> +    libiconv

libiconv should only be required on darwin
