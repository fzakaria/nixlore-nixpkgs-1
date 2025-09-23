From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Tue, 23 Sep 2025 18:24:42 +0000
Message-ID: <388939.rc2373130025@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2373130025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.md b/nixos/modules/services/mail/postal.md
> @@ -0,0 +1,112 @@
> [...]
> +
> +Start by setting up your [domain and DNS](https://docs.postalserver.io/getting-started/dns-configuration).
> +
> +Except for secrets, which should be stored in [`services.postal.environmentFile`](#opt-services.postal.environmentFile),
> +[Postal configuration](https://docs.postalserver.io/getting-started/configuration)
> +can be defined in [`services.postal.settings`](#opt-services.postal.settings).
> +
> +**This example is unsafe, don't store secrets in the nix store.**

I would rather not write unsafe things down.
