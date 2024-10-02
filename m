From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [gnome] handle GNOME 47 extensions
Date: Wed, 02 Oct 2024 18:28:17 +0000
Message-ID: <343905.rc1785055840@nixpkgs.nixlore.dev>
In-Reply-To: <343905.patch.8a7b68d0f59e@nixpkgs.nixlore.dev>
References: <343905@nixpkgs.nixlore.dev> <343905.patch.8a7b68d0f59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343905#discussion_r1785055840
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
> @@ -64,9 +64,10 @@ in rec {
>    gnome44Extensions = mapUuidNames (produceExtensionsList "44");
>    gnome45Extensions = mapUuidNames (produceExtensionsList "45");
>    gnome46Extensions = mapUuidNames (produceExtensionsList "46");
> +  gnome47Extensions = mapUuidNames (produceExtensionsList "47");

all-packages.nix should be updated too.
