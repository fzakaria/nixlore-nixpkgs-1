From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 16:24:04 +0000
Message-ID: <286522.rc1478515184@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.ce77225e21f9@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.ce77225e21f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478515184
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +      oxygen-icons = self.callPackage ./misc/oxygen-icons {};
> +      phonon = self.callPackage ./misc/phonon {};
> +      phonon-vlc = self.callPackage ./misc/phonon-vlc {};
> +      polkit-qt-1 = self.callPackage ./misc/polkit-qt-1 {};
> +      pulseaudio-qt = self.callPackage ./misc/pulseaudio-qt {};
> +
> +      # FIXME: pinned to weird git commits
> +      accounts-qt =

These are waiting for upstream to make a release, which should hopefully happen in time for 6.0.
