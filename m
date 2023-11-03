From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container-diff: init at 0.17.0
Date: Fri, 03 Nov 2023 11:37:28 +0000
Message-ID: <265097.rc1381545461@nixpkgs.nixlore.dev>
In-Reply-To: <265097.patch.daaa9c403b75@nixpkgs.nixlore.dev>
References: <265097@nixpkgs.nixlore.dev> <265097.patch.daaa9c403b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265097#discussion_r1381545461
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/container-diff/default.nix b/pkgs/development/tools/container-diff/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/GoogleContainerTools/container-diff";
> +    description = "A tool for analyzing and comparing container images";
> +    license = licenses.asl20;
> +  };

You need to add yourself as a maintainer https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
