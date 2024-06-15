From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracetest: init at 0.15.3
Date: Sat, 15 Jun 2024 23:20:47 +0000
Message-ID: <275406.rc1641577724@nixpkgs.nixlore.dev>
In-Reply-To: <275406.patch.4b8e60f1dd84@nixpkgs.nixlore.dev>
References: <275406@nixpkgs.nixlore.dev> <275406.patch.4b8e60f1dd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275406#discussion_r1641577724
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracetest/package.nix b/pkgs/by-name/tr/tracetest/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    tests.version = testers.testVersion {
> +      package = tracetest;
> +      # tracetest CLI requires server to be setup
> +      command = "tracetest-server version";
> +    };
> +  };
> +
> +  meta = with lib; {

`meta.platforms` not set
