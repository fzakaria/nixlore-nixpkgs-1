From: "adtya" <adtya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zs: init at 0.4.1
Date: Wed, 22 Nov 2023 12:18:24 +0000
Message-ID: <265245.rc1401961327@nixpkgs.nixlore.dev>
In-Reply-To: <265245.rc1401045630@nixpkgs.nixlore.dev>
References: <265245@nixpkgs.nixlore.dev> <265245.rc1401045630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265245#discussion_r1401961327
X-GitHub-Login: adtya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zs/package.nix b/pkgs/by-name/zs/zs/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    go test ./...
> +  '';
> +

removed it 👍
