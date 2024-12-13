From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binary-object-scanner: init at 3.3.1
Date: Fri, 13 Dec 2024 16:33:16 +0000
Message-ID: <363844.rc1884190520@nixpkgs.nixlore.dev>
In-Reply-To: <363844.rc1884055699@nixpkgs.nixlore.dev>
References: <363844@nixpkgs.nixlore.dev> <363844.rc1884055699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363844#discussion_r1884190520
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binary-object-scanner/deps.nix b/pkgs/by-name/bi/binary-object-scanner/deps.nix
> @@ -0,0 +1,398 @@
> [...]
> +    hash = "sha256-h4HjfRnvH81dW84S3TCPcCfxeQLiLN7b1ZleRNsprFY=";
> +  })
> +  (fetchNuGet {
> +    pname = "Microsoft.NETCore.App.Runtime.linux-x64";
> +    version = "5.0.17";
> +    hash = "sha256-2NpVvrbqct3M1fKiSe/zyt41mf1aV6WUdxIlJod27Ek=";
> +  })
> +  (fetchNuGet {

Here's the full version of that output https://gist.github.com/hughobrien/a613040aa2f5bc77a3513930571ff53b
