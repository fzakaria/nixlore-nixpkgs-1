From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: init at 5.0.9
Date: Sat, 16 Nov 2024 22:17:39 +0000
Message-ID: <340706.rc1845250277@nixpkgs.nixlore.dev>
In-Reply-To: <340706.patch.4e17c3e53fda@nixpkgs.nixlore.dev>
References: <340706@nixpkgs.nixlore.dev> <340706.patch.4e17c3e53fda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340706#discussion_r1845250277
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocis/web.nix b/pkgs/by-name/oc/ocis/web.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit pname version src;
> +    hash = "sha256-3Erva6srdkX1YQ727trx34Ufx524nz19MUyaDQToz6M=";
> +  };
> +
> +  meta = with lib; {

Needs to be completed (you can reuse parts of ocis.meta).
