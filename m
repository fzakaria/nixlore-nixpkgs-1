From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudApps: allow specific multiple licenses
Date: Sun, 18 Aug 2024 14:17:16 +0000
Message-ID: <335595.rc1720987415@nixpkgs.nixlore.dev>
In-Reply-To: <335595.patch.36a6ab3c7afc@nixpkgs.nixlore.dev>
References: <335595@nixpkgs.nixlore.dev> <335595.patch.36a6ab3c7afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335595#discussion_r1720987415
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -4,7 +4,7 @@
>  , sha256 ? ""
>  , appName ? null
>  , appVersion ? null
> -, license
> +, licenses

This is a breaking change to the API.

Documenting that and keeping `license` for a bit and throwing a better error if it's not null should be OK here.
