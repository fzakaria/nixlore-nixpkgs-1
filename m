From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwlb: init at 0-unstable-2024-05-16
Date: Fri, 27 Sep 2024 08:40:07 +0000
Message-ID: <341168.rc1778255925@nixpkgs.nixlore.dev>
In-Reply-To: <341168.patch.21ba7effdca5@nixpkgs.nixlore.dev>
References: <341168@nixpkgs.nixlore.dev> <341168.patch.21ba7effdca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341168#discussion_r1778255925
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  env = {
> +    PREFIX = (placeholder "out");
> +  };

redundant parenthesis
