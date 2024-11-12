From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airdrop-cli: init at 0-unstable-2024-04-13
Date: Tue, 12 Nov 2024 12:06:21 +0000
Message-ID: <355209.rc1837990491@nixpkgs.nixlore.dev>
In-Reply-To: <355209.patch.8ea963f28d94@nixpkgs.nixlore.dev>
References: <355209@nixpkgs.nixlore.dev> <355209.patch.8ea963f28d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355209#discussion_r1837990491
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airdrop-cli/package.nix b/pkgs/by-name/ai/airdrop-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "PREFIX=$(out)"
> +  ];
> +
> +  meta = {
> +    description = "Use Airdrop from the CLI on macOS written in Swift";
> +    homepage = "https://github.com/vldmrkl/airdrop-cli";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ enzime ];

```suggestion
    maintainers = with lib.maintainers; [ Enzime ];
```
```nix
nix-repl> lib.maintainers.enzime 
error:
       … while evaluating the attribute 'maintainers.enzime'
       error: attribute 'enzime' missing
       Did you mean Enzime?

nix-repl> lib.maintainers.Enzime 
{ github = "Enzime"; githubId = 10492681; name = "Michael Hoang"; }
```
