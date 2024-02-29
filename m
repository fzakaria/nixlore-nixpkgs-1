From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Thu, 29 Feb 2024 17:35:05 +0000
Message-ID: <264621.rc1507947914@nixpkgs.nixlore.dev>
In-Reply-To: <264621.rc1502574599@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev> <264621.rc1502574599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1507947914
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneVPL-intel-gpu/package.nix b/pkgs/by-name/on/oneVPL-intel-gpu/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  buildInputs = [ libdrm libva ];
> +
> +  meta = {
> +    description = "oneAPI Video Processing Library Intel GPU implementation";
> +    homepage = "https://github.com/oneapi-src/oneVPL-intel-gpu";
> +    changelog = "";

I'll apply this, thanks!
