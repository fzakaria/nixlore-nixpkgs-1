From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 11:42:03 +0000
Message-ID: <413207.rc2120892144@nixpkgs.nixlore.dev>
In-Reply-To: <413207.patch.638d95a41380@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev> <413207.patch.638d95a41380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#discussion_r2120892144
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unibear/package.nix b/pkgs/by-name/un/unibear/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A lean TUI AI assistant: run your tools, stay in control, no magic tricks.";

```suggestion
    description = "Lean TUI AI assistant";
```

The description should not [start with an article and avoid subjective language](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes).
