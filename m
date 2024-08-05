From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Mon, 05 Aug 2024 14:24:16 +0000
Message-ID: <286496.rc1704204224@nixpkgs.nixlore.dev>
In-Reply-To: <286496.patch.182598702309@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.patch.182598702309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1704204224
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdiff/default.nix b/pkgs/development/python-modules/pdiff/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [ "pdiff" ];
> +
> +  meta = with lib; {
> +    description = "Pretty side-by-side diff";
> +    homepage = "https://github.com/nkouevda/pdiff";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ edmundmiller ];

How about adding `meta.mainProgram`?
