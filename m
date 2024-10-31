From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sblast: init at 0.7.0
Date: Thu, 31 Oct 2024 00:08:46 +0000
Message-ID: <343460.rc1823615965@nixpkgs.nixlore.dev>
In-Reply-To: <343460.rc1822318296@nixpkgs.nixlore.dev>
References: <343460@nixpkgs.nixlore.dev> <343460.rc1822318296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343460#discussion_r1823615965
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blast-ugjka/package.nix b/pkgs/by-name/bl/blast-ugjka/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  vendorHash = "sha256-yPwLilMiDR1aSeuk8AEmuYPsHPRWqiByGLwgkdI5t+s=";
> +
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +  ];
> +
> +  postInstall = ''

fixed so that makerel is not installed (nor built). good catch! and thanks for your reviews :)
