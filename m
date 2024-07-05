From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svlangserver: init
Date: Fri, 05 Jul 2024 09:53:57 +0000
Message-ID: <292950.rc1666603812@nixpkgs.nixlore.dev>
In-Reply-To: <292950.patch.16e23ba2b7db@nixpkgs.nixlore.dev>
References: <292950@nixpkgs.nixlore.dev> <292950.patch.16e23ba2b7db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292950#discussion_r1666603812
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svlangserver/package.nix b/pkgs/by-name/sv/svlangserver/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-CkcKyC2W6NBvxkwYDVHpBF5T2NMiiDVVwR1mftEks54=";
> +  };
> +
> +  npmDepsHash = "sha256-XovXh3weLh7xO96chlYwkqUnzganjLmKcUsAdBhA060=";
> +
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  meta = with lib; {

`with lib;` is considered bad 

https://github.com/NixOS/nixpkgs/issues/208242
