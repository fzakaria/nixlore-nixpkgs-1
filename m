From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-settings-daemon: add drakon64 to maintainers
Date: Mon, 07 Apr 2025 16:45:42 +0000
Message-ID: <396859.rc2031631808@nixpkgs.nixlore.dev>
In-Reply-To: <396859.patch.dba44cb86fbb@nixpkgs.nixlore.dev>
References: <396859@nixpkgs.nixlore.dev> <396859.patch.dba44cb86fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396859#discussion_r2031631808
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
> @@ -43,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      description = "Settings Daemon for the COSMIC Desktop Environment";
>      mainProgram = "cosmic-settings-daemon";
>      license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ nyabinary ];
> +    maintainers = with maintainers; [ nyabinary drakon64 ];

Do we want this to be alphabetically ordered or in order of joining?
