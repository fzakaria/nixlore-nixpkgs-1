From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Wed, 17 Apr 2024 20:49:53 +0000
Message-ID: <293296.rc1569529115@nixpkgs.nixlore.dev>
In-Reply-To: <293296.patch.d9f0c7947673@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev> <293296.patch.d9f0c7947673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#discussion_r1569529115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1168,6 +1168,7 @@ mapAliases ({
>    virtmanager-qt = throw "'virtmanager-qt' has been renamed to/replaced by 'virt-manager-qt'"; # Converted to throw 2023-09-10
>    vivaldi-widevine = throw "'vivaldi-widevine' has been renamed to/replaced by 'widevine-cdm'"; # Added 2023-02-25
>    vkBasalt = vkbasalt; # Added 2022-11-22
> +  vkdt-wayland = throw "'vkdt-wayland' has been replaced by 'vkdt'"; # Added 2024-03-31

we can just alias this, too.
