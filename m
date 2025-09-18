From: "truita" <truita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Thu, 18 Sep 2025 14:36:16 +0000
Message-ID: <411771.rc2359644416@nixpkgs.nixlore.dev>
In-Reply-To: <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2359644416
X-GitHub-Login: truita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/perses.nix b/nixos/tests/perses.nix
> @@ -0,0 +1,35 @@
> [...]
> +  emptyDashboard = pkgs.writers.writeJSON "empty-dashboard.json" {
> +    kind = "Dashboard";
> +    spec = {
> +      display.name = "Empty Dashboard";
> +      panels = [ ];
> +      layouts = [ ];
> +    };
> +  };

This doesn't seem to be used
