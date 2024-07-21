From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: don't propagate bin output
Date: Sun, 21 Jul 2024 13:06:57 +0000
Message-ID: <328804.rc1685735725@nixpkgs.nixlore.dev>
In-Reply-To: <328804.rc1685618176@nixpkgs.nixlore.dev>
References: <328804@nixpkgs.nixlore.dev> <328804.rc1685618176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328804#discussion_r1685735725
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -55,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    outputs = [ "out" "bin" "dev" ] ++ lib.optionals withDocumentation [ "doc" "man" ];
>    separateDebugInfo = true;
> +  propagatedBuildOutputs = [ "out" "dev" ];

added.
