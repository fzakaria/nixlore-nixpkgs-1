From: "connerohnesorge" <connerohnesorge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container-use-mcp-server: init at v0.1.1
Date: Sat, 05 Jul 2025 12:55:05 +0000
Message-ID: <422540.rc2187223481@nixpkgs.nixlore.dev>
In-Reply-To: <422540.rc2186391918@nixpkgs.nixlore.dev>
References: <422540@nixpkgs.nixlore.dev> <422540.rc2186391918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422540#discussion_r2187223481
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

I've been doing this pattern on the mcp servers that I have submitted. Not sure if I should, but thought it would be nice for full text search people. Let me know if I should change it.
