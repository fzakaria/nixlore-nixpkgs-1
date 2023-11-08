From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/maubot: init
Date: Wed, 08 Nov 2023 11:43:48 +0000
Message-ID: <265368.rc1386489684@nixpkgs.nixlore.dev>
In-Reply-To: <265368.patch.00070cf866af@nixpkgs.nixlore.dev>
References: <265368@nixpkgs.nixlore.dev> <265368.patch.00070cf866af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265368#discussion_r1386489684
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/maubot.md b/nixos/modules/services/matrix/maubot.md
> @@ -0,0 +1,103 @@
> [...]
> +5. Optionally, set `services.maubot.plugins` to a list of Maubot
> +   plugins (full list available at https://plugins.maubot.xyz/):
> +   ```nix
> +   services.maubot.plugins = with config.services.maubot.package.plugins; [
> +     reactbot
> +     # This will only change the default config! After you create a
> +     # plugin instance, the default config will be copied into that
> +     # instance's config in Maubot database, and base config changes

```suggestion
     # instance's config in Maubot database, and further default config changes
```
