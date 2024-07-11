From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.beancount-plugin-utils: init at 0.0.4
Date: Thu, 11 Jul 2024 09:32:28 +0000
Message-ID: <325902.rc1673716118@nixpkgs.nixlore.dev>
In-Reply-To: <325902.patch.9cdb9a699879@nixpkgs.nixlore.dev>
References: <325902@nixpkgs.nixlore.dev> <325902.patch.9cdb9a699879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325902#discussion_r1673716118
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount-plugin-utils/default.nix b/pkgs/development/python-modules/beancount-plugin-utils/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  dependencies = with python3.pkgs; [
> +    beancount
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Akuukis/beancount_plugin_utils";
> +    description = "Utils for beancount plugin writers - BeancountError, mark, metaset, etc.";

```suggestion
    description = "Utils for beancount plugin writers - BeancountError, mark, metaset, etc";
```
Please remove the trailing period.
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
