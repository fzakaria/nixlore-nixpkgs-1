From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nc4nix: 0-unstable-2024-03-01 -> 0-unstable-2024-08-01
Date: Fri, 02 Aug 2024 07:27:30 +0000
Message-ID: <331507.rc1701416002@nixpkgs.nixlore.dev>
In-Reply-To: <331507.rc1699971664@nixpkgs.nixlore.dev>
References: <331507@nixpkgs.nixlore.dev> <331507.rc1699971664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331507#discussion_r1701416002
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -8,19 +8,12 @@
>  , patches ? [ ]
>  , description ? null
>  , homepage ? null
> +, unpack ? true # whether to use fetchzip rather than fetchurl

Sounds good :+1: 
Do you want to file a PR for that?
