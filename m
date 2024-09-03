From: "KristianAN" <KristianAN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Tue, 03 Sep 2024 14:00:19 +0000
Message-ID: <321599.rc1742118865@nixpkgs.nixlore.dev>
In-Reply-To: <321599.rc1740610340@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.rc1740610340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1742118865
X-GitHub-Login: KristianAN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  hash =
> +    {
> +      x86_64-linux = "sha256-ttfmTMSK6u2zX87CUYjibr675Xzn4/byWub67e5Ir+I=";
> +      x86_64-darwin = "sha256-bh1yQ7KZ+cwVHTLG+gpYDLPKG2VUcrz88Sqd2tRiKfM=";
> +      aarch64-darwin = "sha256-IV2JPXibv80Odb+1Zkw1YUoutHsi5YaIjyNpAOIUlr4=";
> +    }
> +    ."${stdenv.system}";

Done
