From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sat, 20 Jan 2024 17:07:27 +0000
Message-ID: <264087.rc1460552170@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1375510838@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1375510838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1460552170
X-GitHub-Login: h7x4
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

Feel free to leave it if you'd like. I just didn't see the value of it initially. 

Reading my comment again, it almost sounded a it passive aggressive. Sorry about that.
