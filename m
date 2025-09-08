From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 14:11:21 +0000
Message-ID: <406847.rc2330386003@nixpkgs.nixlore.dev>
In-Reply-To: <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2330386003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.md b/nixos/modules/services/web-apps/ente.md
> @@ -0,0 +1,181 @@
> [...]
> +      # Use agenix, sops-nix or an equivalent secret management solution.
> +      settings = {
> +        s3 = {
> +          use_path_style_urls = true;
> +          b2-eu-cen = {
> +            endpoint = "https://s3.example.com";
> +            region = "us-east-1";
> +            bucket = "b2-eu-cen";

I would use a more descriptive name like ente
