From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Fri, 19 Apr 2024 16:53:32 +0000
Message-ID: <305132.rc1572658214@nixpkgs.nixlore.dev>
In-Reply-To: <305132.rc1572641751@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.rc1572641751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1572658214
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
> @@ -0,0 +1,403 @@
> [...]
> +      description = ''
> +        Configuration options used by Filesender.
> +        See [](https://docs.filesender.org/filesender/v2.0/admin/configuration/)
> +        for available options.
> +      '';
> +    };
> +
> +    simpleSamlPhp = mkOption {

I think it's better because SimpleSAMLphp wants to be monolithic with target application, so I don't quite understand what other application may require it. PHP world is fun...
