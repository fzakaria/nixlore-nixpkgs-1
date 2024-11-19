From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Tue, 19 Nov 2024 10:57:23 +0000
Message-ID: <325824.rc1848120639@nixpkgs.nixlore.dev>
In-Reply-To: <325824.rc1833964224@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.rc1833964224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1848120639
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
> @@ -42,7 +42,7 @@ buildGoModule rec {
>      mainProgram = "museum";
>      platforms = platforms.linux;
>    };
> -  vendorHash = "sha256-Vz9AodHoClSmo51ExdOS4bWH13i1Sug++LQMIsZY2xY=";

Let's keep this PR to ente-web then, I'l leave museum as is for now.
