From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xeus-cling: fix improper linking with LLVM
Date: Sat, 30 Nov 2024 06:11:42 +0000
Message-ID: <351130.rc1864103220@nixpkgs.nixlore.dev>
In-Reply-To: <351130.rc1830181698@nixpkgs.nixlore.dev>
References: <351130@nixpkgs.nixlore.dev> <351130.rc1830181698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351130#discussion_r1864103220
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix
> @@ -11,48 +14,81 @@
> [...]
> +    language = "cpp";
> +    logo32 = fetchurl {
> +      url = "https://upload.wikimedia.org/wikipedia/commons/thumb/1/18/ISO_C%2B%2B_Logo.svg/32px-ISO_C%2B%2B_Logo.svg.png";
> +      hash = "sha256-cr0TB8/j2mkcFhfCkz9F7ZANOuTlWA2OcWtDcXyOjHw=";
> +    };
> +    logo64 = fetchurl {
> +      url = "https://upload.wikimedia.org/wikipedia/commons/thumb/1/18/ISO_C%2B%2B_Logo.svg/64px-ISO_C%2B%2B_Logo.svg.png";
> +      hash = "sha256-nZtJ4bR7GmQttvqEJC9KejOxphrjjxT36L9yOIITFLk=";

Done
