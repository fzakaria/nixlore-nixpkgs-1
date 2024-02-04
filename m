From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Sun, 04 Feb 2024 22:16:43 +0000
Message-ID: <268559.rc1477465613@nixpkgs.nixlore.dev>
In-Reply-To: <268559.rc1470910071@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.rc1470910071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1477465613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tailor-gui/default.nix b/pkgs/os-specific/linux/tailor-gui/default.nix
> @@ -17,7 +17,7 @@ let
>    src = tuxedo-rs.src;
>    sourceRoot = "source/tailor_gui";
>    pname = "tailor_gui";
> -  version = tuxedo-rs.version;
> +  version = "0.2.3";

Just don't forget to update this when r-ryantm comes by.
