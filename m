From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tt-flash: init at 3.3.3
Date: Thu, 14 Aug 2025 15:02:16 +0000
Message-ID: <421689.rc2276894471@nixpkgs.nixlore.dev>
In-Reply-To: <421689.rc2275885588@nixpkgs.nixlore.dev>
References: <421689@nixpkgs.nixlore.dev> <421689.rc2275885588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421689#discussion_r2276894471
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-flash/default.nix b/pkgs/development/python-modules/tt-flash/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pyyaml
> +    pyluwen
> +    tt-tools-common
> +  ];
> +
> +  meta = {
> +    description = "Tenstorrent Firmware Update Utility";
> +    homepage = "https://github.com/tenstorrent/tt-flash";

Done
