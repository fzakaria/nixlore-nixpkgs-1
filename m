From: "cipher-clone" <cipher-clone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Wed, 04 Sep 2024 14:27:34 +0000
Message-ID: <338373.rc1743910928@nixpkgs.nixlore.dev>
In-Reply-To: <338373.rc1743671103@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.rc1743671103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1743910928
X-GitHub-Login: cipher-clone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
> @@ -0,0 +1,60 @@
> +{
> +  lib,
> +  fetchPypi,
> +  python3,
> +}:
> +let
> +  pname = "passhole";
> +  version = "1.10.0";

I think these attributes make more sense at the top, since that would make it easier to maintain. If there is a version change for the package, it is much easier to just change it if it is at the top rather than hunt for it in the file.
