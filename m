From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracetest: init at 0.15.3
Date: Sat, 15 Jun 2024 23:40:52 +0000
Message-ID: <275406.rc1641579628@nixpkgs.nixlore.dev>
In-Reply-To: <275406.patch.4b8e60f1dd84@nixpkgs.nixlore.dev>
References: <275406@nixpkgs.nixlore.dev> <275406.patch.4b8e60f1dd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275406#discussion_r1641579628
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracetest/package.nix b/pkgs/by-name/tr/tracetest/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +, installShellFiles
> +, testers
> +, tracetest
> +}:
> +
> +let
> +  pname = "tracetest";
> +  version = "0.15.4";

Looks like they are already on version 1.3.0.
I guess it's better to update as well.
