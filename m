From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Tue, 12 Mar 2024 15:54:09 +0000
Message-ID: <295279.rc1521727102@nixpkgs.nixlore.dev>
In-Reply-To: <295279.rc1521415525@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.rc1521415525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1521727102
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,19 +1,87 @@
> [...]
> +  This depends on whether you want to evaluate nixos options (options for the operating system)
> +  or just a self defined module.
> +
> +  ## NixOS modules
> +
> +  > Note:
> +  >
> +  > The file `/nixos/lib/eval-config.nix` takes care to evaluate a NixOS configuration with the necessary customization options.

Ideally this files documentation would be linked here. It is very complex i tried to abstract that. Maybe i'll find a better wording
