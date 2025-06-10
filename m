From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfx: init at 0.27.0
Date: Tue, 10 Jun 2025 15:43:13 +0000
Message-ID: <415275.rc2138244566@nixpkgs.nixlore.dev>
In-Reply-To: <415275.patch.29d95e69b7f2@nixpkgs.nixlore.dev>
References: <415275@nixpkgs.nixlore.dev> <415275.patch.29d95e69b7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415275#discussion_r2138244566
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfx/package.nix b/pkgs/by-name/df/dfx/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      deploying, and managing canisters for the Internet Computer.
> +    '';
> +    homepage = "https://github.com/dfinity/sdk";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ hugolgst ];
> +    platforms = platforms.all;
> +    mainProgram = "dfx";
> +  };

Also, the short description could be shorter. Something like `SDK for canister smart contracts on ICP`?

```suggestion
  meta = {
    description = "Software Development Kit for creating and managing canister smart contracts on the ICP blockchain";
    longDescription = ''
      The DFINITY Canister SDK (dfx) is the primary tool for creating,
      deploying, and managing canisters for the Internet Computer.
    '';
    homepage = "https://github.com/dfinity/sdk";
    license = licenses.asl20;
    maintainers = with lib.maintainers; [ hugolgst ];
    platforms = lib.platforms.all;
    mainProgram = "dfx";
  };
```
