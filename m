From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option elasticsearch.prefix
Date: Thu, 08 May 2025 10:25:28 +0000
Message-ID: <405178.rc2079444719@nixpkgs.nixlore.dev>
In-Reply-To: <405178.patch.8b470479ced2@nixpkgs.nixlore.dev>
References: <405178@nixpkgs.nixlore.dev> <405178.patch.8b470479ced2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405178#discussion_r2079444719
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -670,6 +673,16 @@ in
>            default = 9200;
>          };
>  
> +        prefix = lib.mkOption {
> +          description = ''
> +            If provided, adds a prefix to indexes in Elasticsearch. This allows use the same

```suggestion
            If provided, adds a prefix to indexes in Elasticsearch. This allows to use the same
```
