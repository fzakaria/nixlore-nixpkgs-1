From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pulumi-hcloud: init at 1.20.4
Date: Mon, 07 Oct 2024 13:28:43 +0000
Message-ID: <346917.rc1790229658@nixpkgs.nixlore.dev>
In-Reply-To: <346917.patch.a592354e4a3e@nixpkgs.nixlore.dev>
References: <346917@nixpkgs.nixlore.dev> <346917.patch.a592354e4a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346917#discussion_r1790229658
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi-hcloud/default.nix b/pkgs/development/python-modules/pulumi-hcloud/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pythonImportsCheck = [ "pulumi_hcloud" ];
> +
> +  meta = with lib; {
> +    description = "Pulumi python hetzner web services provider";
> +    homepage = "https://github.com/pulumi/pulumi-hcloud";
> +    changelog = "https://github.com/pulumi/pulumi-hcloud/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    maintainers = [ ];

Could you add yourself as a maintainer?
