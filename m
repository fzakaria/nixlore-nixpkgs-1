From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Wed, 07 May 2025 07:17:27 +0000
Message-ID: <403591.rc2076965998@nixpkgs.nixlore.dev>
In-Reply-To: <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2076965998
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
> @@ -77,7 +77,7 @@ rec {
>    gnome46Extensions = mapUuidNames (produceExtensionsList "46");
>    gnome47Extensions = mapUuidNames (produceExtensionsList "47");
>  
> -  # Keep the last three versions in here
> +  # Keep the major versions in here

Which major versions? We have a whole slew of them  above.
