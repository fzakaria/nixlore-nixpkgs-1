From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: 2.1.0 -> 3.1.0
Date: Tue, 19 Dec 2023 21:42:16 +0000
Message-ID: <274079.rc1431965258@nixpkgs.nixlore.dev>
In-Reply-To: <274079.rc1431902993@nixpkgs.nixlore.dev>
References: <274079@nixpkgs.nixlore.dev> <274079.rc1431902993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274079#discussion_r1431965258
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -93,6 +137,6 @@ buildNpmPackage {
>      license = licenses.mit;
>      maintainers = [ maintainers.aacebedo ];
>      mainProgram = "youtube-music";
> -    platforms = platforms.all;
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

I used the one that was build. The value is not so important to me, I just want to get this merged.
