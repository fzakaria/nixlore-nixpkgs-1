From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Fri, 11 Oct 2024 21:57:44 +0000
Message-ID: <345611.rc1797454130@nixpkgs.nixlore.dev>
In-Reply-To: <345611.patch.b9a93b632915@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev> <345611.patch.b9a93b632915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#discussion_r1797454130
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23582,17 +23582,17 @@ with pkgs;
>  
>    wcslib = callPackage ../development/libraries/science/astronomy/wcslib { };
>  
> -  webkitgtk = callPackage ../development/libraries/webkitgtk {

Now the first commit does not evaluate. It references `webkitgtk_4_0` but it is only introduced in the second one.
