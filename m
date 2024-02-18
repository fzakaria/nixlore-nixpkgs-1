From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remnote: 1.13.52 -> 1.14.13
Date: Sun, 18 Feb 2024 18:11:24 +0000
Message-ID: <289598.rc1493818518@nixpkgs.nixlore.dev>
In-Reply-To: <289598.rc1493811455@nixpkgs.nixlore.dev>
References: <289598@nixpkgs.nixlore.dev> <289598.rc1493811455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289598#discussion_r1493818518
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
> @@ -29,22 +32,25 @@ in
> [...]
>      runHook postInstall
>    '';
> +
>    meta = with lib; {
>      description = "A note-taking application focused on learning and productivity";
>      homepage = "https://remnote.com/";
> -    maintainers = with maintainers; [ max-niederman chewblacka ];
> +    maintainers = with maintainers; [ chewblacka ];

Maintainer hasn't been active on this package in at least the last 6 months. Github keeps auto-adding him as a reviewer and not giving any other suggestions.
