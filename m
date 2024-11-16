From: "sedbytes" <sedbytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: init at 2024.12.1
Date: Sat, 16 Nov 2024 18:16:36 +0000
Message-ID: <341253.rc1845172065@nixpkgs.nixlore.dev>
In-Reply-To: <341253.rc1836867983@nixpkgs.nixlore.dev>
References: <341253@nixpkgs.nixlore.dev> <341253.rc1836867983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341253#discussion_r1845172065
X-GitHub-Login: sedbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  appimageTools,
> +  targetPlatform,

Are you sure about this? On a previous derivation I made, I received a review suggesting to use `targetPlatform` so that the derivation is built according to the target inferred / manually supplied which is that place where package is supposed to be run - am I wrong? @FliegendeWurst
