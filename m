From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecov-cli: init at 9.1.1
Date: Sun, 24 Nov 2024 13:15:45 +0000
Message-ID: <358490.rc1855448234@nixpkgs.nixlore.dev>
In-Reply-To: <358490.patch.d377d2b0a509@nixpkgs.nixlore.dev>
References: <358490@nixpkgs.nixlore.dev> <358490.patch.d377d2b0a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358490#discussion_r1855448234
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecov-cli/package.nix b/pkgs/by-name/co/codecov-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    tree-sitter
> +  ];
> +
> +  meta = with lib; {
> +    description = "Codecov Command Line Interface";
> +    homepage = "https://github.com/codecov/codecov-cli";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.veehaitch ];

```suggestion
  meta = {
    description = "Codecov Command Line Interface";
    homepage = "https://github.com/codecov/codecov-cli";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [veehaitch ];
```
