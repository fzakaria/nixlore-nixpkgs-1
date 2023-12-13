From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: 23.09.0.24 -> 23.11.0.82
Date: Wed, 13 Dec 2023 20:18:39 +0000
Message-ID: <274055.rc1425842844@nixpkgs.nixlore.dev>
In-Reply-To: <274055.patch.316c70e2494f@nixpkgs.nixlore.dev>
References: <274055@nixpkgs.nixlore.dev> <274055.patch.316c70e2494f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274055#discussion_r1425842844
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/default.nix b/pkgs/applications/networking/remote/citrix-workspace/default.nix
> @@ -5,7 +5,6 @@
>  
>  let
>    inherit (callPackage ./sources.nix { }) supportedVersions unsupportedVersions;
> -  mkCitrix = callPackage ./generic.nix { };

This wasn't used.
