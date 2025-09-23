From: "jasanfarah" <jasanfarah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamal-proxy: init at 0.9.1
Date: Tue, 23 Sep 2025 11:59:26 +0000
Message-ID: <415043.rc2372071771@nixpkgs.nixlore.dev>
In-Reply-To: <415043.rc2250185412@nixpkgs.nixlore.dev>
References: <415043@nixpkgs.nixlore.dev> <415043.rc2250185412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415043#discussion_r2372071771
X-GitHub-Login: jasanfarah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kamal-proxy/package.nix b/pkgs/by-name/ka/kamal-proxy/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  subPackages = [ "cmd/kamal-proxy" ];
> +
> +  env.CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

Added thank you!
