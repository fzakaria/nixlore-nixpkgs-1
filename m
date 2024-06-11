From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-documents: init at 0.7.0; python311Packages.drf-extra-fields: init at 3.7.0
Date: Tue, 11 Jun 2024 18:00:42 +0000
Message-ID: <312866.rc1635286948@nixpkgs.nixlore.dev>
In-Reply-To: <312866.rc1635084609@nixpkgs.nixlore.dev>
References: <312866@nixpkgs.nixlore.dev> <312866.rc1635084609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312866#discussion_r1635286948
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-documents/default.nix b/pkgs/development/python-modules/netbox-documents/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  propagatedBuildInputs = [
> +    drf-extra-fields
> +  ];
> +
> +  checkInputs = [
> +    netbox
> +  ];
> +

I thought this would be a solution to it, which is why I included this also in the first version. See https://github.com/NixOS/nixpkgs/pull/301273#discussion_r1583345550 and https://github.com/NixOS/nixpkgs/pull/312866#discussion_r1609892185
