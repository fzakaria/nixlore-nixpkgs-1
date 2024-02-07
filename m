From: "Ligthiago" <Ligthiago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdl: init at 0.15.1
Date: Wed, 07 Feb 2024 09:25:49 +0000
Message-ID: <286179.rc1481164395@nixpkgs.nixlore.dev>
In-Reply-To: <286179.rc1481033273@nixpkgs.nixlore.dev>
References: <286179@nixpkgs.nixlore.dev> <286179.rc1481033273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286179#discussion_r1481164395
X-GitHub-Login: Ligthiago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdl/package.nix b/pkgs/by-name/td/tdl/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=github.com/iyear/tdl/pkg/consts.Version=${version}"
> +  ];
> +
> +  doCheck = false;

Tries to test download and upload capabilities and fails due to unreachable network, so "Requires network access" comment is fine, I guess.
