From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk}: add passthru.updateScript, update
Date: Thu, 10 Apr 2025 13:59:18 +0000
Message-ID: <367552.rc2037495512@nixpkgs.nixlore.dev>
In-Reply-To: <367552.patch.110d7b29b302@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev> <367552.patch.110d7b29b302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552#discussion_r2037495512
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
> @@ -19,19 +19,19 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.${finalAttrs.version}.tar.gz";
> -    hash = "sha256-op5cDILQglVAW/oajc0rdrMC02JZZ8bdER1B1qWPkSk=";
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/${pname}";
> +    tag = version;
> +    hash = "sha256-/0TyqSFBZ/6xwJnX8ePEQTSwrwgi5R8fmRw3wTS/6a8=";

```suggestion
    hash = "sha256-jrcaUQXoSwZq9HILX5+rDBj+9/N3l7hUWZHZHS653UI=";
```
