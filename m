From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Sat, 17 Feb 2024 05:47:14 +0000
Message-ID: <288898.rc1493233812@nixpkgs.nixlore.dev>
In-Reply-To: <288898.rc1491842231@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev> <288898.rc1491842231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#discussion_r1493233812
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5755,7 +5755,7 @@ with pkgs;
>  
>    joystickwake = callPackage ../tools/games/joystickwake { };
>  
> -  juce = callPackage ../development/misc/juce {
> +  juce = callPackage ../by-name/ju/juce/package.nix {

Sorry, I didn't see that we were overriding stdenv for darwin. This looks fine
