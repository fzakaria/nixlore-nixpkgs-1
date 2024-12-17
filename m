From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.122.3 -> 1.123.0
Date: Tue, 17 Dec 2024 18:35:06 +0000
Message-ID: <365957.rc1889035518@nixpkgs.nixlore.dev>
In-Reply-To: <365957.patch.ceaedafdcb9c@nixpkgs.nixlore.dev>
References: <365957@nixpkgs.nixlore.dev> <365957.patch.ceaedafdcb9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365957#discussion_r1889035518
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -84,7 +84,7 @@ let
>    src = fetchFromGitHub {
>      owner = "immich-app";
>      repo = "immich";
> -    rev = "v${version}";

Why the change?
