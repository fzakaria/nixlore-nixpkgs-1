From: "flacks" <flacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citrix-workspace: 24.5.0.76 -> 24.8.0.98
Date: Mon, 02 Dec 2024 16:28:42 +0000
Message-ID: <360106.rc1866165816@nixpkgs.nixlore.dev>
In-Reply-To: <360106.rc1866133772@nixpkgs.nixlore.dev>
References: <360106@nixpkgs.nixlore.dev> <360106.rc1866133772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360106#discussion_r1866165816
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
> @@ -201,7 +201,7 @@ stdenv.mkDerivation rec {
>      rm $out/opt/citrix-icaclient/lib/UIDialogLibWebKit.so || true
>  
>      # We support only Gstreamer 1.0
> -    rm $ICAInstDir/util/{gst_aud_{play,read},gst_*0.10,libgstflatstm0.10.so}
> +    rm $ICAInstDir/util/{gst_aud_{play,read},gst_*0.10,libgstflatstm0.10.so} || true

It took me a good while to understand how this package works/builds. Hopefully it can be cleaned up more in the future :)
