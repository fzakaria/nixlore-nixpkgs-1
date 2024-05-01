From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] blanket: 0.6.0 -> 0.7.0
Date: Wed, 01 May 2024 07:16:20 +0000
Message-ID: <308159.rc1585964349@nixpkgs.nixlore.dev>
In-Reply-To: <308159@nixpkgs.nixlore.dev>
References: <308159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308159#discussion_r1585964349
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blanket/package.nix b/pkgs/by-name/bl/blanket/package.nix
> @@ -35,6 +36,7 @@ python3Packages.buildPythonApplication rec {
>    ];
>  
>    buildInputs = [
> +    blueprint-compiler

Should be fine in the nativeBuildInputs, its just a compiler not a runtime dependency.
