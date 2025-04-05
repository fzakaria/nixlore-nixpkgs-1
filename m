From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sat, 05 Apr 2025 16:44:24 +0000
Message-ID: <370444.rc2029915062@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1929719348@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1929719348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2029915062
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vars.nix b/nixos/tests/vars.nix
> @@ -0,0 +1,115 @@
> [...]
> +        # Interact with the process
> +        interact_with_process(process, interactions)
> +
> +        # Wait for the process to complete
> +        process.wait()
> +
> +        vars_folder = Path("vars")
> +        print(list(vars_folder.glob("*")))

ah sure, the tests are not working currently anyway, so I wouldn't think too hard about them for now :)
