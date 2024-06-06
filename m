From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steampipePackages.steampipe-plugins-aws: init at 0.132.0
Date: Thu, 06 Jun 2024 09:46:09 +0000
Message-ID: <299274.rc1629159032@nixpkgs.nixlore.dev>
In-Reply-To: <299274.rc1628441145@nixpkgs.nixlore.dev>
References: <299274@nixpkgs.nixlore.dev> <299274.rc1628441145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299274#discussion_r1629159032
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  doCheck = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp $GOPATH/bin/${pname} $out/${pname}.plugin

Thanks for the review! I replaced pname by steampipe-plugin-aws.
