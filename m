From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: fix session termination bug
Date: Sun, 23 Mar 2025 19:25:49 +0000
Message-ID: <392258.rc2009206113@nixpkgs.nixlore.dev>
In-Reply-To: <392258.rc2009149103@nixpkgs.nixlore.dev>
References: <392258@nixpkgs.nixlore.dev> <392258.rc2009149103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392258#discussion_r2009206113
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -28,6 +28,8 @@ buildGoModule rec {
>      vendorHash
>      ;
>  
> +  env.GOEXPERIMENT = "nosynchashtriemap";

Have resolved via https://github.com/NixOS/nixpkgs/commit/1de35b7af080dab016595f528494c87e97eeeeb5 thanks! :grin:
