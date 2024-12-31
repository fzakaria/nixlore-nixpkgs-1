From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torzu: init at unstable 12.15.24
Date: Tue, 31 Dec 2024 14:35:01 +0000
Message-ID: <368370.rc1900141147@nixpkgs.nixlore.dev>
In-Reply-To: <368370.rc1900140981@nixpkgs.nixlore.dev>
References: <368370@nixpkgs.nixlore.dev> <368370.rc1900140981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368370#discussion_r1900141147
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/torzu/package.nix b/pkgs/by-name/to/torzu/package.nix
> @@ -0,0 +1,244 @@
> [...]
> +  vulkan-headers,
> +  vulkan-loader,
> +  yasm,
> +  simpleini,
> +  zlib,
> +  vulkan-memory-allocator,
> +  zstd,
> +}:

(Just move `stdenv` to the top, right after `lib`)
