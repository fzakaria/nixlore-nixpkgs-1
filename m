From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli-extensions.containerapp: init at 0.3.53
Date: Mon, 15 Jul 2024 06:09:22 +0000
Message-ID: <326954.rc1677346825@nixpkgs.nixlore.dev>
In-Reply-To: <326954.r2176914326@nixpkgs.nixlore.dev>
References: <326954@nixpkgs.nixlore.dev> <326954.r2176914326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326954#discussion_r1677346825
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
> @@ -441,7 +441,7 @@ py.pkgs.toPythonApplication (
>        sourceProvenance = [ sourceTypes.fromSource ];
>        license = licenses.mit;
>        mainProgram = "az";
> -      maintainers = with maintainers; [ katexochen ] ++ lib.teams.stridtech.members;
> +      maintainers = with maintainers; [ katexochen giggio ] ++ lib.teams.stridtech.members;

You should add yourself as maintainer of the extension you are adding, not as maintainer of azure-cli. ;)
