From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add iroh service
Date: Thu, 04 Jul 2024 23:25:27 +0000
Message-ID: <324648.rc1666105601@nixpkgs.nixlore.dev>
In-Reply-To: <324648.patch.bc3957bfd7a4@nixpkgs.nixlore.dev>
References: <324648@nixpkgs.nixlore.dev> <324648.patch.bc3957bfd7a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324648#discussion_r1666105601
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/iroh.nix b/nixos/modules/services/network-filesystems/iroh.nix
> @@ -0,0 +1,275 @@
> [...]
> +
> +  # Option declarations for our module.
> +  options = {
> +    services.iroh = {
> +
> +      # By convention, modules have an "enable" option that determines whether they are active or
> +      # not.
> +      enable = mkEnableOption "Iroh is a protocol for syncing bytes. Bytes of any size, across any number of devices. Use iroh to create apps that scale different.";

`mkEnableOption` prepends something like `"Whether to enable "` and appends `"."` to the text you pass to it
