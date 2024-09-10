From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.humann: init at 3.0.0
Date: Tue, 10 Sep 2024 12:45:16 +0000
Message-ID: <340539.rc1751880954@nixpkgs.nixlore.dev>
In-Reply-To: <340539.patch.509f94195272@nixpkgs.nixlore.dev>
References: <340539@nixpkgs.nixlore.dev> <340539.patch.509f94195272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340539#discussion_r1751880954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/humann-db/package.nix b/pkgs/by-name/hu/humann-db/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +in
> +runCommand "humann-db"
> +  (rec {
> +    version = "0-${db_version}";
> +
> +    nucleotide = fetchzip {
> +      name = "full_chocophlan.v296_${db_version}";
> +      url = "http://huttenhower.sph.harvard.edu/humann_data/chocophlan/full_chocophlan.v296_${db_version}.tar.gz";

Do the urls support https?
