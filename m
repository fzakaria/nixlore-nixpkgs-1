From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptracker: init at 0.25.7
Date: Wed, 10 Jan 2024 20:54:30 +0000
Message-ID: <280039.rc1447957152@nixpkgs.nixlore.dev>
In-Reply-To: <280039.r1814154002@nixpkgs.nixlore.dev>
References: <280039@nixpkgs.nixlore.dev> <280039.r1814154002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280039#discussion_r1447957152
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/poptracker/default.nix b/pkgs/applications/misc/poptracker/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    longDescription = ''
> +      Universal, scriptable randomizer tracking solution that is open source. Supports auto-tracking.
> +
> +      PopTracker packs should be placed in `~/PopTracker/packs` or `./packs`.
> +    '';
> +    homepage = "https://github.com/black-sliver/PopTracker";
> +    changelog = "https://github.com/black-sliver/PopTracker/releases/tag/v${version}";
> +    license = licenses.gpl3;

The use of `gpl3` is deprecated and you should use either `gpl3Only` or `gpl3Plus`.
