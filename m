From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninjabrain-bot: init at 1.5.1
Date: Thu, 08 Jan 2026 09:14:39 +0000
Message-ID: <342187.rc2671546419@nixpkgs.nixlore.dev>
In-Reply-To: <342187.patch.6dd1cec62bf1@nixpkgs.nixlore.dev>
References: <342187@nixpkgs.nixlore.dev> <342187.patch.6dd1cec62bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342187#discussion_r2671546419
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Ninjabrain1";
> +    repo = "Ninjabrain-Bot";
> +    tag = version;
> +    hash = "sha256-r8TpL3VLf2QHwFS+DdjxgxyuZu167fP6/lN7a8e9opM=";
> +  };
> +
> +  doCheck = false;

The [contribution guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#new-packages) require "special packaging choices" to be documented, one of them being disabling of tests. Please add a code comment for why comments are disabled.
