From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 9.5.3 -> 9.5.4
Date: Mon, 06 May 2024 03:48:34 +0000
Message-ID: <309450.rc1590508585@nixpkgs.nixlore.dev>
In-Reply-To: <309450.patch.25fd4e6075b3@nixpkgs.nixlore.dev>
References: <309450@nixpkgs.nixlore.dev> <309450.patch.25fd4e6075b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309450#discussion_r1590508585
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -69,7 +69,7 @@ buildGoModule rec {
>  
>    passthru = {
>      updateScript = nix-update-script {
> -      extraArgs = [ "--version-regex" "^v(9\.5\.([0-9.]+))" ];
> +      extraArgs = [ "--version-regex" "v(9\.5\.[0-9]+)" ];

I believe the issue may have been the ^
