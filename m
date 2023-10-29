From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sun, 29 Oct 2023 22:05:06 +0000
Message-ID: <264087.rc1375520937@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1375510838@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1375510838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1375520937
X-GitHub-Login: mweinelt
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

I think this is a marker for an editor to highlight this as python. I might be wrong.
