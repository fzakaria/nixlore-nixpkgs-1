From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-jq: init at 0.1.1
Date: Sun, 02 Mar 2025 18:01:32 +0000
Message-ID: <386438.rc1976682840@nixpkgs.nixlore.dev>
In-Reply-To: <386438.patch.105bae2869e1@nixpkgs.nixlore.dev>
References: <386438@nixpkgs.nixlore.dev> <386438.patch.105bae2869e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386438#discussion_r1976682840
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-jq/default.nix b/pkgs/development/python-modules/llm-jq/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  dependencies = [
> +    llm
> +  ];
> +
> +  pythonImportsCheck = [ "llm_jq" ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };

This can be dropped actually as it is the default for all `python3Packages.*` packages.
