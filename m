From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.34.0 -> 0.35.3
Date: Mon, 16 Dec 2024 05:29:13 +0000
Message-ID: <356864.rc1886193304@nixpkgs.nixlore.dev>
In-Reply-To: <356864.rc1886193156@nixpkgs.nixlore.dev>
References: <356864@nixpkgs.nixlore.dev> <356864.rc1886193156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356864#discussion_r1886193304
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbound-main/package.nix b/pkgs/by-name/up/upbound-main/package.nix
> @@ -0,0 +1,5 @@
> +{ callPackage }:
> +
> +callPackage ../upbound/package-common.nix {
> +  version-channel = "main";
> +}

Packages in pkgs/by-name must be isolated, they are not allowed to refer to outside files.
