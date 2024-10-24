From: "WoutSwinkels" <WoutSwinkels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpi: init at 1.0.6
Date: Thu, 24 Oct 2024 09:35:29 +0000
Message-ID: <349522.rc1814638841@nixpkgs.nixlore.dev>
In-Reply-To: <349522.rc1812275801@nixpkgs.nixlore.dev>
References: <349522@nixpkgs.nixlore.dev> <349522.rc1812275801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349522#discussion_r1814638841
X-GitHub-Login: WoutSwinkels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpi/package.nix b/pkgs/by-name/tp/tpi/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-hSWDr1XuD6x96QV2QIdhGPQ00Sg7G5O5bkFNTdUx0ug=";
> +
> +  meta = {
> +    description = "CLI tool to control your Turing Pi 2 board";
> +    homepage = "https://github.com/turing-machines/tpi";
> +    license = lib.licenses.asl20;

Thank you for the explanation. I will add it
