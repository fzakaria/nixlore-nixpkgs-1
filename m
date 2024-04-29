From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Mon, 29 Apr 2024 23:39:09 +0000
Message-ID: <307833.rc1583921329@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.2a6e74ce5c1d@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.2a6e74ce5c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1583921329
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openimagedenoise/default.nix b/pkgs/development/libraries/openimagedenoise/default.nix
> @@ -9,9 +9,21 @@
>    python3,
>    stdenv,
>    tbb,
> +  darwin,
> +  xcodebuild,
> +  appleMetalSupport ? false,

Existing param list is alphabetized, please keep it that way.
