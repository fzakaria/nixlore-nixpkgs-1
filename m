From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgui: fix build on darwin
Date: Thu, 30 May 2024 15:32:43 +0000
Message-ID: <315917.rc1620963269@nixpkgs.nixlore.dev>
In-Reply-To: <315917.rc1620962125@nixpkgs.nixlore.dev>
References: <315917@nixpkgs.nixlore.dev> <315917.rc1620962125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315917#discussion_r1620963269
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imtui/default.nix b/pkgs/development/libraries/imtui/default.nix
> @@ -45,10 +46,6 @@ stdenv.mkDerivation rec {
>      "-DIMTUI_INSTALL_IMGUI_HEADERS:BOOL=OFF"
>    ];
>  
> -  postInstall = ''
> -    rm -rf $out/include/imgui

Yes.
