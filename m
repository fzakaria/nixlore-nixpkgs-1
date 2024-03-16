From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libajantv2: Add hint about new upstream/build failure with obs-studio / remove me as maintainer
Date: Sat, 16 Mar 2024 19:35:51 +0000
Message-ID: <296484.rc1527233288@nixpkgs.nixlore.dev>
In-Reply-To: <296484.patch.0656b96023ca@nixpkgs.nixlore.dev>
References: <296484@nixpkgs.nixlore.dev> <296484.patch.0656b96023ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296484#discussion_r1527233288
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libajantv2/default.nix b/pkgs/development/libraries/libajantv2/default.nix
> @@ -6,6 +6,9 @@
>  , pkg-config
>  }:
>  
> +# Warning: We are aware that the upstream changed and there are new release,

s/release/releases/
