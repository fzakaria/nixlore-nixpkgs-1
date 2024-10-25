From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlc: adopt
Date: Fri, 25 Oct 2024 07:03:52 +0000
Message-ID: <349728.rc1816114698@nixpkgs.nixlore.dev>
In-Reply-To: <349728.rc1807472882@nixpkgs.nixlore.dev>
References: <349728@nixpkgs.nixlore.dev> <349728.rc1807472882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349728#discussion_r1816114698
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlc/package.nix b/pkgs/by-name/sq/sqlc/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --zsh <($out/bin/sqlc completion zsh)
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = sqlc;
> +    command = "sqlc version";
> +    version = "v${version}";
> +  };

Yeah, let's keep it for now.
