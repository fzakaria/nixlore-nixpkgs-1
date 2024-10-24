From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qodana-cli: init at 2024.1.8
Date: Thu, 24 Oct 2024 07:55:26 +0000
Message-ID: <331073.rc1814461249@nixpkgs.nixlore.dev>
In-Reply-To: <331073.patch.d3ec53a6d040@nixpkgs.nixlore.dev>
References: <331073@nixpkgs.nixlore.dev> <331073.patch.d3ec53a6d040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331073#discussion_r1814461249
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qodana-cli/package.nix b/pkgs/by-name/qo/qodana-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    install -DTm755 $src $out/bin/qodana-cli
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/JetBrains/qodana-cli";
> +    description = "JetBrains Qodana’s official command line tool";

Not really useful, but I can't come up with something better
