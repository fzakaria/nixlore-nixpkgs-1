From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: init at 5.0.9
Date: Sun, 17 Nov 2024 02:08:42 +0000
Message-ID: <340706.rc1845273798@nixpkgs.nixlore.dev>
In-Reply-To: <340706.rc1845250277@nixpkgs.nixlore.dev>
References: <340706@nixpkgs.nixlore.dev> <340706.rc1845250277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340706#discussion_r1845273798
X-GitHub-Login: xinyangli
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

> Needs to be completed (you can reuse parts of ocis.meta).


Oh, sorry about that, I forgot to stage the change 😢
