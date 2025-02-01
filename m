From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trdsql: init at 1.1.0
Date: Sat, 01 Feb 2025 20:13:40 +0000
Message-ID: <378213.rc1938337970@nixpkgs.nixlore.dev>
In-Reply-To: <378213.patch.6f8174705943@nixpkgs.nixlore.dev>
References: <378213@nixpkgs.nixlore.dev> <378213.patch.6f8174705943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378213#discussion_r1938337970
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trdsql/package.nix b/pkgs/by-name/tr/trdsql/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "CLI tool that can execute SQL queries on CSV, LTSV, JSON, YAML and TBLN. Can output to various formats.";

Please change so that it fits the [conventions](https://nixos.org/manual/nixpkgs/stable/#var-meta-description)
