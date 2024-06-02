From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lime3ds: init at 2114
Date: Sun, 02 Jun 2024 15:44:10 +0000
Message-ID: <313821.rc1623496558@nixpkgs.nixlore.dev>
In-Reply-To: <313821.patch.60c881713318@nixpkgs.nixlore.dev>
References: <313821@nixpkgs.nixlore.dev> <313821.patch.60c881713318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313821#discussion_r1623496558
X-GitHub-Login: SuperSandro2000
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

```suggestion
    url = "https://raw.githubusercontent.com/Lime3DS/compatibility-list/b0c8b6b80d716db6b957ba103c7a9e17ead24d55/compatibility_list.json";
```
otherwise the hash doesn't match anymore with the next commit
