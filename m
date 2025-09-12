From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tektoncd-cli-pac: init at 0.37.0
Date: Fri, 12 Sep 2025 22:42:11 +0000
Message-ID: <411357.rc2345548547@nixpkgs.nixlore.dev>
In-Reply-To: <411357.patch.1e66baf758ea@nixpkgs.nixlore.dev>
References: <411357@nixpkgs.nixlore.dev> <411357.patch.1e66baf758ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411357#discussion_r2345548547
X-GitHub-Login: Defelo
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

Please keep the package name and the directory name (currently `tektoncd-cli-pac`) in sync
