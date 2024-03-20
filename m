From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicep: init at 0.26.54
Date: Wed, 20 Mar 2024 06:41:09 +0000
Message-ID: <285440.rc1531565495@nixpkgs.nixlore.dev>
In-Reply-To: <285440.patch.1f6ad19df490@nixpkgs.nixlore.dev>
References: <285440@nixpkgs.nixlore.dev> <285440.patch.1f6ad19df490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285440#discussion_r1531565495
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeCheckInputs = [ mono ];
> +
> +  testProjectFile = "src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj";
> +
> +  passthru.updateScript = ./updater.sh;
> +
> +  meta = with lib; {

Could you remove with lib; ?
