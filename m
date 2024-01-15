From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundtracker: 1.0.3 -> 1.0.4, use fetchzip
Date: Mon, 15 Jan 2024 13:41:17 +0000
Message-ID: <280061.rc1452391693@nixpkgs.nixlore.dev>
In-Reply-To: <280061.rc1452370445@nixpkgs.nixlore.dev>
References: <280061@nixpkgs.nixlore.dev> <280061.rc1452370445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280061#discussion_r1452391693
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundtracker/default.nix b/pkgs/applications/audio/soundtracker/default.nix
> @@ -8,19 +8,21 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    pname = "soundtracker";
> -  version = "1.0.3";
> +  version = "1.0.4";
>  
> -  src = fetchurl {
> +  src = fetchzip {

ok thank you for clarification, i think for consumers(users) there is no difference
