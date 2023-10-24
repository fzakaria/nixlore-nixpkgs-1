From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.tsja: init at 0.5.0
Date: Tue, 24 Oct 2023 23:29:23 +0000
Message-ID: <262224.rc1370938150@nixpkgs.nixlore.dev>
In-Reply-To: <262224.patch.47646a34bae8@nixpkgs.nixlore.dev>
References: <262224@nixpkgs.nixlore.dev> <262224.patch.47646a34bae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262224#discussion_r1370938150
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tsja.nix b/nixos/tests/tsja.nix
> @@ -0,0 +1,33 @@
> [...]
> +        };
> +      };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    master.wait_for_unit("postgresql")
> +    master.sleep(10)

why is this needed? Could you add a comment?
