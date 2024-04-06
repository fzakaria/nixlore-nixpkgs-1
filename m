From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: reference 32-bit binaries only if multiArch
Date: Sat, 06 Apr 2024 20:38:03 +0000
Message-ID: <302172.rc1554706743@nixpkgs.nixlore.dev>
In-Reply-To: <302172.patch.9bcd91ba09db@nixpkgs.nixlore.dev>
References: <302172@nixpkgs.nixlore.dev> <302172.patch.9bcd91ba09db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302172#discussion_r1554706743
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -18,6 +18,7 @@
>  , passthru ? {}
>  , extraPreBwrapCmds ? ""
>  , extraBwrapArgs ? []
> +, multiArch ? false # Whether to include 32bit packages

Is defaulting to false intended?
