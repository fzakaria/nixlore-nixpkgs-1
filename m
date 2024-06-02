From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lime3ds: init at 2114
Date: Sun, 02 Jun 2024 15:52:05 +0000
Message-ID: <313821.rc1623497816@nixpkgs.nixlore.dev>
In-Reply-To: <313821.rc1623496558@nixpkgs.nixlore.dev>
References: <313821@nixpkgs.nixlore.dev> <313821.rc1623496558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313821#discussion_r1623497816
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lime3ds/package.nix b/pkgs/by-name/li/lime3ds/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +, enableQt ? true , kdePackages
> +, enableQtTranslations ? enableQt
> +, enableCubeb ? true , cubeb
> +, useDiscordRichPresence ? false , rapidjson
> +}: let
> +  compat-list = fetchurl {
> +    name = "lime3ds-compat-list";
> +    url = "https://raw.githubusercontent.com/Lime3DS/compatibility-list/master/compatibility_list.json";

Thanks!
