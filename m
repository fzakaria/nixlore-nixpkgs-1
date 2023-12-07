From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] devcontainers-cli: init at 0.54.1
Date: Thu, 07 Dec 2023 06:28:57 +0000
Message-ID: <271392.rc1418451569@nixpkgs.nixlore.dev>
In-Reply-To: <271392.rc1414611800@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev> <271392.rc1414611800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392#discussion_r1418451569
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  fetchzip,
> +  nodejs_18
> +}:
> +let
> +  pname = "devcontainers-cli";
> +  version = "0.54.1";
> +  hash = "sha256-L6sVDmKuFmrf9Bm9M54ABmmWFVB8ZlqU+5gAeITBS1Q=";
> +in

It's better to leave like this or use the finalAttrs pattern.
