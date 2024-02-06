From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylelint: init at 16.2.0
Date: Tue, 06 Feb 2024 10:37:10 +0000
Message-ID: <285348.rc1479556347@nixpkgs.nixlore.dev>
In-Reply-To: <285348.patch.3f9cd38c38a2@nixpkgs.nixlore.dev>
References: <285348@nixpkgs.nixlore.dev> <285348.patch.3f9cd38c38a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285348#discussion_r1479556347
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stylelint/extensions/stylelint-config-clean-order/package.nix b/pkgs/by-name/st/stylelint/extensions/stylelint-config-clean-order/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  dontNpmBuild = true;
> +  npmDepsHash = "sha256-b3lxKp+mK3wZUrks3nzcNjW/MNZTS3VH+eyJYsEK2hc=";
> +  npmFlags = [ "--legacy-peer-deps" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/kutsan/stylelint-config-clean-order";
> +    description = "A clean and complete config for stylelint-order.";

description sholu not end with period(.)
