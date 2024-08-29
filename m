From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lprobe: init at 0.1.3
Date: Thu, 29 Aug 2024 06:55:12 +0000
Message-ID: <337174.rc1735666251@nixpkgs.nixlore.dev>
In-Reply-To: <337174.r2267829931@nixpkgs.nixlore.dev>
References: <337174@nixpkgs.nixlore.dev> <337174.r2267829931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337174#discussion_r1735666251
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/lprobe/default.nix b/pkgs/tools/networking/lprobe/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = with lib; {
> +    description = "A command-line tool to perform Local Health Check Probes inside Container Images (ECS, Docker)";
> +    homepage = "https://github.com/fivexl/lprobe";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ cageyv ];
> +    mainProgram = "lprobe";
> +  };
> +}

This file is a duplicate, please remove it - `pkgs/by-name` should be preferred when creating new packages
