From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binary-object-scanner: init at 3.3.1
Date: Sat, 14 Dec 2024 19:54:42 +0000
Message-ID: <363844.rc1885371538@nixpkgs.nixlore.dev>
In-Reply-To: <363844.rc1884055699@nixpkgs.nixlore.dev>
References: <363844@nixpkgs.nixlore.dev> <363844.rc1884055699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363844#discussion_r1885371538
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

Wow that's much better, thanks for catching it. I've updated the file. 
The only reason I did it the manual way was inexperience, and it seemed easier at the time.
