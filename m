From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openleadr-rs: init at 0.1.3
Date: Sat, 14 Mar 2026 00:33:41 +0000
Message-ID: <351771.rc2934346712@nixpkgs.nixlore.dev>
In-Reply-To: <351771.patch.079c7de13847@nixpkgs.nixlore.dev>
References: <351771@nixpkgs.nixlore.dev> <351771.patch.079c7de13847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351771#discussion_r2934346712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openleadr-rs/package.nix b/pkgs/by-name/op/openleadr-rs/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  SQLX_OFFLINE = "true";
> +  # Disable tests. Several tests in the client require a live database
> +  # connection. We avoid this by disabling all tests. This is bad, and there
> +  # is an outstanding issue on the upstream project's board to avoid depending
> +  # on live database connections inside tests. Perhaps there's a good way to
> +  # spin up a database in the context of the nix build for testing, but I
> +  # don't know it.
> +  # See https://github.com/orgs/OpenLEADR/projects/1?pane=issue&itemId=83420564

```suggestion
  # See https://github.com/OpenLEADR/openleadr-rs/issues/53
```

We have postgresqlTestHook for that
