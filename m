From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.reflex: init at 0.5.9
Date: Sat, 10 Aug 2024 02:22:10 +0000
Message-ID: <333337.rc1712489532@nixpkgs.nixlore.dev>
In-Reply-To: <333337.patch.bc0a29f04930@nixpkgs.nixlore.dev>
References: <333337@nixpkgs.nixlore.dev> <333337.patch.bc0a29f04930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333337#discussion_r1712489532
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +  pythonImportsCheck = [ "reflex" ];
> +
> +  meta = with lib; {
> +    description = "Web apps in pure Python";
> +    homepage = "https://github.com/reflex-dev/reflex";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ pbsds ];

How about adding `meta.mainProgram`?
https://github.com/reflex-dev/reflex/tree/v0.5.9?tab=readme-ov-file#-create-your-first-app
