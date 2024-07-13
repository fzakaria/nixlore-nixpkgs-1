From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chirp: 0.4.0-unstable-2024-05-24 -> 0.4.0-unstable-2024-07-05, python311Packages.suds: init at 1.1.2
Date: Sat, 13 Jul 2024 15:37:47 +0000
Message-ID: <326171.rc1676846026@nixpkgs.nixlore.dev>
In-Reply-To: <326171.rc1674409581@nixpkgs.nixlore.dev>
References: <326171@nixpkgs.nixlore.dev> <326171.rc1674409581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326171#discussion_r1676846026
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
> @@ -10,13 +10,13 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "chirp";
> -  version = "0.4.0-unstable-2024-05-24";
> +  version = "0.4.0-unstable-2024-07-05";

In the interest of moving the core changes forward I am going to resolve these and plan on a follow-up PR once the chirp package is updated/stable again.
