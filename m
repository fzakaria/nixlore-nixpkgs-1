From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Tue, 28 Jan 2025 14:25:04 +0000
Message-ID: <374070.rc1932265297@nixpkgs.nixlore.dev>
In-Reply-To: <374070.rc1923009615@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.rc1923009615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1932265297
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +    command = mkOption {
> +      type = types.str;
> +      default = "sync";
> +      description = "The recyclarr command to run (e.g., sync).";
> +    };
> +
> +    configFile = mkOption {

The lack of documentation and examples regarding the use of `genJqSecretsReplacementSnippet` made it unclear how it works. I will apply the change and conduct a test usage.
