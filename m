From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemo-seahorse: init at 6.4.0
Date: Fri, 28 Feb 2025 17:17:56 +0000
Message-ID: <381413.rc1975760039@nixpkgs.nixlore.dev>
In-Reply-To: <381413.patch.0e1026474f2d@nixpkgs.nixlore.dev>
References: <381413@nixpkgs.nixlore.dev> <381413.patch.0e1026474f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381413#discussion_r1975760039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemo-seahorse/package.nix b/pkgs/by-name/ne/nemo-seahorse/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    pkg-config
> +    ninja
> +    cmake
> +    dbus-glib
> +    libcryptui
> +    gcr
> +    libnotify
> +    gnupg

You are sure those 5 are nativeBuildInputs?
