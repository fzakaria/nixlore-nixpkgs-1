From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.gitui: init at 0-unstable-2025-05-26
Date: Mon, 26 May 2025 16:59:35 +0000
Message-ID: <411158.rc2107658329@nixpkgs.nixlore.dev>
In-Reply-To: <411158.patch.523818e7ca24@nixpkgs.nixlore.dev>
References: <411158@nixpkgs.nixlore.dev> <411158.patch.523818e7ca24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411158#discussion_r2107658329
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/gitui/default.nix b/pkgs/by-name/ya/yazi/plugins/gitui/default.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  mkYaziPlugin,
> +}:
> +let
> +  pname = "gitui.yazi";

Most packages either use `rec` for the pname, or simply write it out twice. Not 100% sure what the best way to do it is, input from someone more experienced in these matters would be nice. :)
