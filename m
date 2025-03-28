From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: add optional dependencies for help and browser support
Date: Fri, 28 Mar 2025 10:51:15 +0000
Message-ID: <393339.rc2018403890@nixpkgs.nixlore.dev>
In-Reply-To: <393339.patch.2164766ad2a5@nixpkgs.nixlore.dev>
References: <393339@nixpkgs.nixlore.dev> <393339.patch.2164766ad2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393339#discussion_r2018403890
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
> @@ -1,9 +1,18 @@
>  {
>    python3Packages,
>    withPlaywright ? false,
> +  withBrowser ? false,
> +  withHelp ? false,
> +  withOptional ? false,

We should add the WithAll option here as well right ? Or did i miss it ?
