From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 17 Sep 2024 21:16:45 +0000
Message-ID: <324911.rc1764026405@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1764005577@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1764005577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1764026405
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -7,148 +7,290 @@
> [...]
> +        "path"
> +      ]
> +    )
> +    (mkRenamedOptionModule
> +      [
> +        "virtualisation"
> +        "xen"
> +        "storePath"

I don't think so. We're selecting a path, not a package.
