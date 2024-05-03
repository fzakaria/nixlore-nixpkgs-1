From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inotify-info: unstable-2024-01-05 -> 0.0.1
Date: Fri, 03 May 2024 19:49:53 +0000
Message-ID: <308759.rc1589668555@nixpkgs.nixlore.dev>
In-Reply-To: <308759.rc1589267324@nixpkgs.nixlore.dev>
References: <308759@nixpkgs.nixlore.dev> <308759.rc1589267324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308759#discussion_r1589668555
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inotify-info/package.nix b/pkgs/by-name/in/inotify-info/package.nix
> @@ -22,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/mikesart/inotify-info";
>      license = licenses.mit;
>      mainProgram = "inotify-info";
> -    maintainers = with maintainers; [ motiejus ];
> +    maintainers = with maintainers; [motiejus];

This was automatically formatted with alejandra formatter.
