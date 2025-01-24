From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: correct versionCheckHook use
Date: Fri, 24 Jan 2025 21:09:27 +0000
Message-ID: <376275.rc1929232877@nixpkgs.nixlore.dev>
In-Reply-To: <376275.patch.1217130d9958@nixpkgs.nixlore.dev>
References: <376275@nixpkgs.nixlore.dev> <376275.patch.1217130d9958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376275#discussion_r1929232877
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbound/package.nix b/pkgs/by-name/up/upbound/package.nix
> @@ -50,6 +50,10 @@ stdenvNoCC.mkDerivation {
>      installShellCompletion --bash --name up <(echo complete -C up up)
>    '';
> 
> +  # FIXME: error when running `env -i envision`:

Is this `envision` or `upbound`?
