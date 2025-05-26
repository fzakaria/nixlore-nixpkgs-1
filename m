From: "Felipe-9" <Felipe-9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.gitui: init at 0-unstable-2025-05-26
Date: Mon, 26 May 2025 17:12:11 +0000
Message-ID: <411158.rc2107668021@nixpkgs.nixlore.dev>
In-Reply-To: <411158.rc2107658329@nixpkgs.nixlore.dev>
References: <411158@nixpkgs.nixlore.dev> <411158.rc2107658329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411158#discussion_r2107668021
X-GitHub-Login: Felipe-9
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

Oh i see, i dont have much strong opinion how to do so. i just did the `let...in` block because it seemed simpler on the evaluation to have only those few constants repeated instead of all of the variables (as it would be with `rec`). Im a newbie tho, take my opinion as a grain of salt.
