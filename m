From: "albertilagan" <albertilagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdall-proxy: init at 0.15.5
Date: Sat, 01 Mar 2025 05:54:56 +0000
Message-ID: <385501.rc1976313764@nixpkgs.nixlore.dev>
In-Reply-To: <385501.rc1976312901@nixpkgs.nixlore.dev>
References: <385501@nixpkgs.nixlore.dev> <385501.rc1976312901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385501#discussion_r1976313764
X-GitHub-Login: albertilagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = {
> +    description = "A cloud native Identity Aware Proxy and Access Control Decision service";
> +    homepage = "https://dadrus.github.io/heimdall";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ albertilagan ];
> +    mainProgram = "heimdall-proxy";
> +    pname = "heimdall-proxy";

Oops, was testing it earlier. Fixed.
