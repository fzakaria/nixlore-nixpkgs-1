From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jinja-lsp: init at 0.1.81
Date: Wed, 30 Oct 2024 10:13:53 +0000
Message-ID: <341074.rc1822289787@nixpkgs.nixlore.dev>
In-Reply-To: <341074.patch.de6795e89398@nixpkgs.nixlore.dev>
References: <341074@nixpkgs.nixlore.dev> <341074.patch.de6795e89398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341074#discussion_r1822289787
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jinja-lsp/package.nix b/pkgs/by-name/ji/jinja-lsp/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  cargoHash = "sha256-vMoDbUDImDp+DPjS0rfJD9hYUa79bKsDUyAhAZvEyxA=";
> +
> +  meta = with lib; {
> +    description = "jinja-lsp enhances minijinja development experience by providing Helix/Nvim users with advanced features such as autocomplete, syntax highlighting, hover, goto definition, code actions and linting.";
> +    homepage = "https://github.com/uros-5/jinja-lsp";
> +    changelog = "https://github.com/uros-5/jinja-lsp/releases";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lytedev ];

```suggestion
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ lytedev ];
```
