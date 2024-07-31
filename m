From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.certbot-dns-linode: init at 2.11.0
Date: Wed, 31 Jul 2024 12:18:05 +0000
Message-ID: <331147.rc1698412280@nixpkgs.nixlore.dev>
In-Reply-To: <331147.patch.4c0822f195bf@nixpkgs.nixlore.dev>
References: <331147@nixpkgs.nixlore.dev> <331147.patch.4c0822f195bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331147#discussion_r1698412280
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot-dns-linode/default.nix b/pkgs/development/python-modules/certbot-dns-linode/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pytestFlagsArray = [ "-o cache_dir=$(mktemp -d)" ];
> +
> +  meta = certbot.meta // {
> +    description = "Linode DNS Authenticator plugin for Certbot
> +";

```suggestion
    description = "Linode DNS Authenticator plugin for Certbot";
```
