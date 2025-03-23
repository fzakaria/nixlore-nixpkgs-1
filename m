From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: fix session termination bug
Date: Sun, 23 Mar 2025 09:05:28 +0000
Message-ID: <392258.rc2009054088@nixpkgs.nixlore.dev>
In-Reply-To: <392258.rc2009050498@nixpkgs.nixlore.dev>
References: <392258@nixpkgs.nixlore.dev> <392258.rc2009050498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392258#discussion_r2009054088
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -22,6 +23,7 @@ let
>  in
>  buildGoModule rec {
>    inherit
> +    env

I'm not sure if there's convention for ordering of attr values within buildGoModule - please let me know if you'd like the value in a differing spot to where it is
