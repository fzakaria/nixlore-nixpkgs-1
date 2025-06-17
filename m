From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Tue, 17 Jun 2025 20:34:49 +0000
Message-ID: <417630.rc2153122237@nixpkgs.nixlore.dev>
In-Reply-To: <417630.r2937018635@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.r2937018635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2153122237
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr/package.nix b/pkgs/by-name/st/structurizr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    done
> +    exec ${jre}/bin/java -cp "\$CLASSPATH" com.structurizr.cli.StructurizrCliApplication "\$@"
> +    EOF
> +
> +    chmod +x $out/bin/structurizr-cli
> +  '';
> +
> +  meta = with lib; {

You could also add `meta.mainProgram`.
