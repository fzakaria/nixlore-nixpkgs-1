From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Patch to allow Workrave GNOME extension to work
Date: Sat, 05 Jul 2025 15:11:32 +0000
Message-ID: <422726.rc2187359460@nixpkgs.nixlore.dev>
In-Reply-To: <422726.patch.578a897f6270@nixpkgs.nixlore.dev>
References: <422726@nixpkgs.nixlore.dev> <422726.patch.578a897f6270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422726#discussion_r2187359460
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
> @@ -79,6 +81,21 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = "./autogen.sh";
>  
> +  configureFlags = [ "--enable-gnome45" ];
> +
> +  patches = [ ./fix-workrave-paths.patch ];

Where is the patch coming from? If you wrote it, have you tried to submit it upstream?
