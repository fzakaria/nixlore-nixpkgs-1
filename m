From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pulumi-hcloud: init at 1.20.4
Date: Mon, 07 Oct 2024 13:25:42 +0000
Message-ID: <346917.rc1790224181@nixpkgs.nixlore.dev>
In-Reply-To: <346917.patch.a592354e4a3e@nixpkgs.nixlore.dev>
References: <346917@nixpkgs.nixlore.dev> <346917.patch.a592354e4a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346917#discussion_r1790224181
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi-hcloud/default.nix b/pkgs/development/python-modules/pulumi-hcloud/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    parver
> +    pulumi
> +    semver
> +  ];
> +
> +  doCheck = false;

Why do you disable tests? Could you leave a comment in the code?
