From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: init at 0.4.0
Date: Thu, 15 May 2025 21:49:10 +0000
Message-ID: <407462.rc2092006292@nixpkgs.nixlore.dev>
In-Reply-To: <407462.rc2091999365@nixpkgs.nixlore.dev>
References: <407462@nixpkgs.nixlore.dev> <407462.rc2091999365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407462#discussion_r2092006292
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oniux/package.nix b/pkgs/by-name/on/oniux/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-wWB/ch8DB2tO4+NuNDaGv8K4AbV5/MbyY01oRGai86A=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-tUOxs9bTcXS3Gq6cHYe+eAGAEYSRvf3JVGugBImbvJM=";
> +

done
