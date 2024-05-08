From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.shimmy: init at 1.3.0, python311Packages.dm-control: init at 1.0.19, python311Packages.noxe-xunitmp: init at 0.4.1
Date: Wed, 08 May 2024 09:41:14 +0000
Message-ID: <309980.rc1593745519@nixpkgs.nixlore.dev>
In-Reply-To: <309980.rc1593240999@nixpkgs.nixlore.dev>
References: <309980@nixpkgs.nixlore.dev> <309980.rc1593240999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309980#discussion_r1593745519
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-control/default.nix b/pkgs/development/python-modules/dm-control/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Google DeepMind's software stack for physics-based simulation and Reinforcement Learning environments, using MuJoCo";
> +    homepage = "https://github.com/google-deepmind/dm_control";
> +    changelog = "https://github.com/google-deepmind/dm_control/releases/tag/${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ GaetanLepage ];

Ok thanks !
This is how `nix-init` does it though, so it might be worth adapting the tool. cc @figsoda
