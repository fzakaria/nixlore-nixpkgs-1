From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flashlabel-yxwl: init at 1.2.1
Date: Tue, 29 Apr 2025 21:42:07 +0000
Message-ID: <350375.rc2067472302@nixpkgs.nixlore.dev>
In-Reply-To: <350375.rc2062992786@nixpkgs.nixlore.dev>
References: <350375@nixpkgs.nixlore.dev> <350375.rc2062992786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350375#discussion_r2067472302
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashlabel-yxwl/package.nix b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "flashlabel-yxwl";
> +  version = "1.2.1";
> +
> +  src = fetchurl {
> +    url = "https://help.flashlabel.com/helpdesk/attachments/150080666194";

Thanks, what a mess… so they’ve moved on from distributing software through help desk attachments and have set up a short URL to redirect to the current release—both promising moves—but the new host is some self-promotional file sharing website that’s not designed for direct downloads. Not sure how best to handle that; I’ve updated the URL but it looks pretty fragile.
