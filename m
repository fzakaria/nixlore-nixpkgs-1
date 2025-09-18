From: "netbrain" <netbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tektoncd-cli-pac: init at 0.37.0
Date: Thu, 18 Sep 2025 09:58:02 +0000
Message-ID: <411357.rc2358295048@nixpkgs.nixlore.dev>
In-Reply-To: <411357.rc2345548547@nixpkgs.nixlore.dev>
References: <411357@nixpkgs.nixlore.dev> <411357.rc2345548547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411357#discussion_r2358295048
X-GitHub-Login: netbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tektoncd-cli-pac/package.nix b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  installShellFiles,
> +  stdenv,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "tkn-pac";

sure , go ahead, i tried rebasing and removing the versionCheckProgram, but that didn't resolve the issue.
