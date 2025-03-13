From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slacky: init at 0.0.5
Date: Thu, 13 Mar 2025 17:05:28 +0000
Message-ID: <375653.rc1993969702@nixpkgs.nixlore.dev>
In-Reply-To: <375653.rc1993960546@nixpkgs.nixlore.dev>
References: <375653@nixpkgs.nixlore.dev> <375653.rc1993960546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375653#discussion_r1993969702
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slacky/package.nix b/pkgs/by-name/sl/slacky/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    hash = "sha256-nDxmzZqi7xEe4hnY6iXJg+613lSKElWxvF3w8bRDW90=";
> +  };
> +
> +  npmDepsHash = "sha256-9+4cxeQw2Elug+xIgzNvpaSMgDVlBFz/+TW1jJwDm40=";
> +
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  # NODE_OPTIONS = "--openssl-legacy-provider";

yeah it's not necessary
