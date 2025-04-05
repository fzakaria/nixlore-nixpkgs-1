From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: add version attribute
Date: Sat, 05 Apr 2025 20:54:39 +0000
Message-ID: <396370.rc2029968592@nixpkgs.nixlore.dev>
In-Reply-To: <396370.rc2029963616@nixpkgs.nixlore.dev>
References: <396370@nixpkgs.nixlore.dev> <396370.rc2029963616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396370#discussion_r2029968592
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/build-eclipse.nix b/pkgs/applications/editors/eclipse/build-eclipse.nix
> @@ -30,6 +30,7 @@
>  
>  stdenv.mkDerivation rec {
>    inherit name src;
> +  version = productVersion;

ah, thanks -- done!
