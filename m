From: "tri-ler" <tri-ler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Update octoprint plugins
Date: Mon, 05 Aug 2024 19:36:39 +0000
Message-ID: <319931.rc1704552427@nixpkgs.nixlore.dev>
In-Reply-To: <319931.rc1704408157@nixpkgs.nixlore.dev>
References: <319931@nixpkgs.nixlore.dev> <319931.rc1704408157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319931#discussion_r1704552427
X-GitHub-Login: tri-ler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -231,15 +271,100 @@ in
> [...]
> +      backoff
> +      sentry-sdk
> +      bson
> +      distro
> +    ];
> +
> +    meta = with lib; {
> +      description = "Securely monitor and control your OctoPrint-connected printer from anywhere for free with Obico. Get unlimited live webcam streaming, full OctoPrint remote access, printer status notifications, and a free companion mobile app for iOS and Android. The best part? AI-powered failure detection watches your prints so you don’t have to.";

Would like to keep it consistent with the other plugins
