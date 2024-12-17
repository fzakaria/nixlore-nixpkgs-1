From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: fix broken links in assertions
Date: Tue, 17 Dec 2024 16:12:41 +0000
Message-ID: <365642.rc1888812998@nixpkgs.nixlore.dev>
In-Reply-To: <365642.patch.51d3af589afd@nixpkgs.nixlore.dev>
References: <365642@nixpkgs.nixlore.dev> <365642.patch.51d3af589afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365642#discussion_r1888812998
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -512,15 +512,15 @@ in
>            message = ''
>              The option `services.keycloak.settings.hostname-url' has been removed.
>              Set `services.keycloak.settings.hostname' instead.
> -            See [New Hostname options](https://www.keycloak.org/docs/25.0.0/upgrading/#new-hostname-options) for details.
> +            See [New Hostname options](https://www.keycloak.org/docs/latest/upgrading/#new-hostname-options) for details.

```suggestion
            See [New Hostname options](https://www.keycloak.org/docs/25.0.6/upgrading/#new-hostname-options) for details.
```
