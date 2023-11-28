From: "octodi" <octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: init at 0.29.2
Date: Tue, 28 Nov 2023 17:17:25 +0000
Message-ID: <270664.rc1408118210@nixpkgs.nixlore.dev>
In-Reply-To: <270664.rc1408079521@nixpkgs.nixlore.dev>
References: <270664@nixpkgs.nixlore.dev> <270664.rc1408079521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270664#discussion_r1408118210
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +, makeWrapper
> +}:
> +
> +let
> +  pname = "caido";
> +  version = "0.29.2";
> +  name = "caido-desktop-linux-v${version}-e0f8102b";
> +  nameExecutable = pname;

Does it now look [good](https://github.com/NixOS/nixpkgs/pull/270664/commits/333185fdb8fb471d11b0f0ad71b35477a07399b2)?
