From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-settings-daemon: add drakon64 to maintainers
Date: Mon, 07 Apr 2025 17:18:00 +0000
Message-ID: <396859.rc2031678572@nixpkgs.nixlore.dev>
In-Reply-To: <396859.rc2031631808@nixpkgs.nixlore.dev>
References: <396859@nixpkgs.nixlore.dev> <396859.rc2031631808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396859#discussion_r2031678572
X-GitHub-Login: JohnRTitor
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

Either one is fine.
