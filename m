From: "astrobeastie" <astrobeastie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spot-automata: init at 2.16.2
Date: Thu, 13 Aug 2026 12:11:28 +0000
Message-ID: <419673.rc3775195363@nixpkgs.nixlore.dev>
In-Reply-To: <419673.rc3775172444@nixpkgs.nixlore.dev>
References: <419673@nixpkgs.nixlore.dev> <419673.rc3775172444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419673#discussion_r3775195363
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spot-automata/package.nix b/pkgs/by-name/sp/spot-automata/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "C++/Python LTL and ω-automata manipulation library and tools";
> +    homepage = "https://spot.lre.epita.fr/";

spot.lrde.epita.fr rediects to spot.lre.epita.fr
