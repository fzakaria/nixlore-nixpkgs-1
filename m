From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmex: 1.6.3 -> 1.8.0
Date: Tue, 05 Nov 2024 16:24:23 +0000
Message-ID: <349736.rc1829653236@nixpkgs.nixlore.dev>
In-Reply-To: <349736.rc1819901272@nixpkgs.nixlore.dev>
References: <349736@nixpkgs.nixlore.dev> <349736.rc1819901272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349736#discussion_r1829653236
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/mmex/default.nix b/pkgs/applications/office/mmex/default.nix
> @@ -36,6 +47,8 @@ stdenv.mkDerivation rec {
>    '';
>  
>    nativeBuildInputs = [
> +    appstream # for appstreamcli
> +    appstream-glib

I checked this, they seem to be only used during build. I've also set strictDeps = true;
