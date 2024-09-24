From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usage: init at 0.3.1
Date: Tue, 24 Sep 2024 11:32:54 +0000
Message-ID: <343947.rc1773165132@nixpkgs.nixlore.dev>
In-Reply-To: <343947.rc1773158122@nixpkgs.nixlore.dev>
References: <343947@nixpkgs.nixlore.dev> <343947.rc1773158122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343947#discussion_r1773165132
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usage/package.nix b/pkgs/by-name/us/usage/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion { package = usage; };
> +  };
> +
> +  meta = {
> +    homepage = "https://usage.jdx.dev";
> +    description = "A specification for CLIs";

thx, changed
