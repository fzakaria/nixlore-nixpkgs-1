From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu-rs: 5.5.2 -> 5.5.3
Date: Wed, 06 Mar 2024 03:25:08 +0000
Message-ID: <268547.rc1513766625@nixpkgs.nixlore.dev>
In-Reply-To: <268547.rc1513750733@nixpkgs.nixlore.dev>
References: <268547@nixpkgs.nixlore.dev> <268547.rc1513750733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268547#discussion_r1513766625
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -19,13 +19,13 @@
> [...]
> +  version = "5.5.3";
>  
>    src = fetchFromGitHub {
>      owner = "Shizcow";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-6yO2S6j/BD6x/bsuTFKAKvARl1n94KRiPwpmswmUOPU=";
> +    sha256 = "sha256-05Ia+GHeL8PzOwR7H+NEVhKJVMPhlIaQLwGfvwOAl0g=";

What's the difference? Or did the `fetchFromGitHub` signature change recently? Committing either way ...
