From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infrastructure-agent: init at 1.57.2
Date: Thu, 24 Oct 2024 19:03:42 +0000
Message-ID: <350792.rc1815571403@nixpkgs.nixlore.dev>
In-Reply-To: <350792.patch.d353f6161f1b@nixpkgs.nixlore.dev>
References: <350792@nixpkgs.nixlore.dev> <350792.patch.d353f6161f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350792#discussion_r1815571403
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infrastructure-agent/package.nix b/pkgs/by-name/in/infrastructure-agent/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  subPackages = [
> +    "cmd/newrelic-infra"
> +    "cmd/newrelic-infra-ctl"
> +    "cmd/newrelic-infra-service"
> +  ];
> +
> +  meta = with lib; {

Please avoid `with lib`.

See: https://nix.dev/guides/best-practices.html#with-scopes
