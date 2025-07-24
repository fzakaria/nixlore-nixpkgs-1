From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-core-utils: init at 5.14.1
Date: Thu, 24 Jul 2025 15:09:47 +0000
Message-ID: <400366.rc2228808912@nixpkgs.nixlore.dev>
In-Reply-To: <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
References: <400366@nixpkgs.nixlore.dev> <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400366#discussion_r2228808912
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +let
> +  # TODO: remove once in a release
> +  packageLock = fetchurl {
> +    url = "https://github.com/nodejs/node-core-utils/raw/7d5ac23df66c9ee12ed4837da85fe8ea4b1f7280/package-lock.json";
> +    hash = "sha256-stQiXCdfaSfTJqQr0oZeOpFfPsjIRWtRCwcAcd/QJtU=";
> +  };
> +in
> +buildNpmPackage rec {

Use finalAttrs ?
