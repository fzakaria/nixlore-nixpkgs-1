From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-depolymerization: init at 0-unstable-2024-06-17
Date: Tue, 17 Sep 2024 18:45:40 +0000
Message-ID: <342595.rc1763731881@nixpkgs.nixlore.dev>
In-Reply-To: <342595.patch.628fa4ecb363@nixpkgs.nixlore.dev>
References: <342595@nixpkgs.nixlore.dev> <342595.patch.628fa4ecb363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342595#discussion_r1763731881
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-depolymerization/package.nix b/pkgs/by-name/ta/taler-depolymerization/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Wire gateway for Bitcoin/Ethereum";
> +    homepage = "https://git.taler.net/depolymerization.git/";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = [
> +      # maintained by the team working on NGI-supported software, no group for this yet

Maybe would make sense to create it, if you plan on adding yourself in it?
