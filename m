From: "connerohnesorge" <connerohnesorge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container-use-mcp-server: init at v0.1.1
Date: Tue, 22 Jul 2025 10:54:41 +0000
Message-ID: <422540.rc2222163859@nixpkgs.nixlore.dev>
In-Reply-To: <422540.rc2186391918@nixpkgs.nixlore.dev>
References: <422540@nixpkgs.nixlore.dev> <422540.rc2186391918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422540#discussion_r2222163859
X-GitHub-Login: connerohnesorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/container-use-mcp-server/package.nix b/pkgs/by-name/co/container-use-mcp-server/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "container-use-mcp-server";

yes please @Aleksanaa , I can do a fix merge renaming ones i have already created to their upstream names if needed
