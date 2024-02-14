From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elegant-sddm: init at unstable-2024-02-08
Date: Wed, 14 Feb 2024 21:32:36 +0000
Message-ID: <287243.rc1490092650@nixpkgs.nixlore.dev>
In-Reply-To: <287243.rc1490089538@nixpkgs.nixlore.dev>
References: <287243@nixpkgs.nixlore.dev> <287243.rc1490089538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287243#discussion_r1490092650
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/elegant-sddm/default.nix b/pkgs/data/themes/elegant-sddm/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    qtgraphicaleffects
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  installPhase = ''

Thank you for this detailed reminder. I copied the code from another sddm theme which apparently is not calling the pre/post hooks.
I added them back.
