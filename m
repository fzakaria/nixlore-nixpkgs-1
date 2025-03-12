From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecspresso: init at 2.4.6
Date: Wed, 12 Mar 2025 18:02:50 +0000
Message-ID: <387350.rc1992033768@nixpkgs.nixlore.dev>
In-Reply-To: <387350.patch.770aeb38c873@nixpkgs.nixlore.dev>
References: <387350@nixpkgs.nixlore.dev> <387350.patch.770aeb38c873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387350#discussion_r1992033768
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecspresso/package.nix b/pkgs/by-name/ec/ecspresso/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-X main.Version=${version}"
> +  ];
> +
> +  doCheck = false;
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    $out/bin/ecspresso version | grep ${version} > /dev/null

sure, I didn't know of it thank you :)
