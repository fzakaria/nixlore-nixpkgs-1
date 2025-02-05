From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volatility2-bin: init at 2.6.1
Date: Wed, 05 Feb 2025 01:46:45 +0000
Message-ID: <379461.rc1942137585@nixpkgs.nixlore.dev>
In-Reply-To: <379461.patch.4bb0cf44b826@nixpkgs.nixlore.dev>
References: <379461@nixpkgs.nixlore.dev> <379461.patch.4bb0cf44b826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379461#discussion_r1942137585
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volatility2-bin/package.nix b/pkgs/by-name/vo/volatility2-bin/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    }
> +    .${stdenv.hostPlatform.system};
> +  hash =
> +    {
> +      x86_64-linux = "sha256-ucG6oR4gBRUjMmHRr9QNenc04ENvwLvyCzSAqIoAiwM=";
> +      x86_64-darwin = "sha256-BObRSSGUra1y/oo3ZFfIGi2PdHDX2gZy315x7R9DQPk=";
> +    }
> +    .${stdenv.hostPlatform.system};

Throw error if other system is used
