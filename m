From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: 2.4.1 -> 2.4.2, add maintainer, migrate by-name, add version check
Date: Mon, 06 May 2024 17:08:31 +0000
Message-ID: <308951.rc1591314640@nixpkgs.nixlore.dev>
In-Reply-To: <308951.patch.6fc65a60ee02@nixpkgs.nixlore.dev>
References: <308951@nixpkgs.nixlore.dev> <308951.patch.6fc65a60ee02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308951#discussion_r1591314640
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +          mkdir -p $out/bin
> +          cp ${name} $out/bin/${name}
> +        '';
> +
> +        meta.mainProgram = name;
> +      };
> +    in
> +    testers.testVersion {

This is fine, it can be kept.
