From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: use patched util-linuxMinimal
Date: Tue, 20 May 2025 01:25:06 +0000
Message-ID: <407810.rc2096686379@nixpkgs.nixlore.dev>
In-Reply-To: <407810.patch.4cf4acae57e3@nixpkgs.nixlore.dev>
References: <407810@nixpkgs.nixlore.dev> <407810.patch.4cf4acae57e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407810#discussion_r2096686379
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -331,6 +332,17 @@ let
>        ldflags = versionldflags;
>      }).overrideAttrs
>        overrideContainerdAttrs;
> +
> +  # TODO (#405952): remove this patch. We had to add it to avoid a mass rebuild
> +  # for the 25.05 release. Once the above PR is merged, switch back to plain util-linuxMinimal.

> the above PR

Which PR? Is this missing from the comment?
