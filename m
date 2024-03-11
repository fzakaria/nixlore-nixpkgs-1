From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netscanner: init at 0.4.1
Date: Mon, 11 Mar 2024 09:18:37 +0000
Message-ID: <294899.rc1519372619@nixpkgs.nixlore.dev>
In-Reply-To: <294899.rc1519369438@nixpkgs.nixlore.dev>
References: <294899@nixpkgs.nixlore.dev> <294899.rc1519369438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294899#discussion_r1519372619
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netscanner/package.nix b/pkgs/by-name/ne/netscanner/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +let
> +  pname = "netscanner";
> +  version = "0.4.0";
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version;
> +
> +  nativeBuildInputs = [ makeWrapper ];

I guess that this is depends on the point of view of the maintainer.
