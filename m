From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goto: init at 2.1.0-unstable-2020-11-15
Date: Fri, 02 May 2025 12:35:16 +0000
Message-ID: <403594.rc2071550486@nixpkgs.nixlore.dev>
In-Reply-To: <403594.rc2071533157@nixpkgs.nixlore.dev>
References: <403594@nixpkgs.nixlore.dev> <403594.rc2071533157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403594#discussion_r2071550486
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goto/package.nix b/pkgs/by-name/go/goto/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  nix-update-script,
> +  runCommand,
> +  stdenvNoCC,
> +}:
> +
> +let
> +  owner = "iridakos";
> +  rev = "b7fda54e0817b9cb47e22a78bd00b4571011cf58";

Just add `# no tags` comment, but you can move the 2 two within `fetchFromGithub`
