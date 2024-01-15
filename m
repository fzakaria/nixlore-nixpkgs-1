From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Mon, 15 Jan 2024 21:46:25 +0000
Message-ID: <264087.rc1452760997@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1375510838@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1375510838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1452760997
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matter-server.nix b/nixos/tests/matter-server.nix
> @@ -0,0 +1,46 @@
> [...]
> +        fabricId = 7654;
> +        port = 1234;
> +        storagePath = "test-matter-server";
> +      };
> +    };
> +  };
> +
> +  testScript = /* python */ ''

This is indeed an editor guide to syntax highlight the nix string. Please let me know if I should remove it still.
