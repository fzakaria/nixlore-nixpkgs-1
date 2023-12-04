From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Mon, 04 Dec 2023 21:20:11 +0000
Message-ID: <272029.rc1414513264@nixpkgs.nixlore.dev>
In-Reply-To: <272029.patch.d1f33201effb@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev> <272029.patch.d1f33201effb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#discussion_r1414513264
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kernel-rust.nix b/nixos/tests/kernel-rust.nix
> @@ -0,0 +1,30 @@
> [...]
> +        }
> +      ];
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("default.target")
> +    machine.succeed("modprobe rust_out_of_tree")
> +  '';

Nice test.
