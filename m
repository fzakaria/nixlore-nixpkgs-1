From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Color transformation language init
Date: Sun, 01 Sep 2024 00:27:02 +0000
Message-ID: <338697.rc1739939280@nixpkgs.nixlore.dev>
In-Reply-To: <338697@nixpkgs.nixlore.dev>
References: <338697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338697#discussion_r1739939280
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/color-transformation-language/default.nix b/pkgs/by-name/co/color-transformation-language/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    aces-container
> +  ];
> +
> +  meta = {
> +    description = "The Color Transformation Language (CTL";
> +    homepage = "https://github.com/ampas/CTL";
> +    changelog = "https://github.com/ampas/CTL/blob/${src.rev}/CHANGELOG";
> +    license = lib.licenses.unfree; # FIXME: nix-init did not find a license

should also use the new AMPAS license
