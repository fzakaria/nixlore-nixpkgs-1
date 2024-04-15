From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fork-cleaner: init at 2.3.1
Date: Mon, 15 Apr 2024 01:44:26 +0000
Message-ID: <303817.rc1565064465@nixpkgs.nixlore.dev>
In-Reply-To: <303817.rc1564989933@nixpkgs.nixlore.dev>
References: <303817@nixpkgs.nixlore.dev> <303817.rc1564989933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303817#discussion_r1565064465
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fork-cleaner/package.nix b/pkgs/by-name/fo/fork-cleaner/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      description = "Quickly clean up unused forks on your github account";
> +      homepage = "https://github.com/caarlos0/fork-cleaner";
> +      changelog = "https://github.com/caarlos0/fork-cleaner/releases/tag/${version}";
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [isabelroses];
> +      mainProgram = "fork-cleaner";
> +    };
> +  }

See https://github.com/NixOS/nixpkgs/pull/303997#discussion_r1564643804. I think that convention might be changing ahah.
