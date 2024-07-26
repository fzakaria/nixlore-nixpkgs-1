From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-scratch: init at 0.2.1
Date: Fri, 26 Jul 2024 21:31:51 +0000
Message-ID: <328416.rc1693622896@nixpkgs.nixlore.dev>
In-Reply-To: <328416.patch.9ba89a14d9ef@nixpkgs.nixlore.dev>
References: <328416@nixpkgs.nixlore.dev> <328416.patch.9ba89a14d9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328416#discussion_r1693622896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-scratch/package.nix b/pkgs/by-name/sw/sway-scratch/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "sway-scratch";
> +  version = "0.2.1";

```suggestion
  version = "0.2.1";

```
