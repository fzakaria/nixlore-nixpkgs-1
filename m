From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sledtool: init at 0.1.3
Date: Fri, 04 Jul 2025 02:56:02 +0000
Message-ID: <398402.rc2184190569@nixpkgs.nixlore.dev>
In-Reply-To: <398402.patch.902a72c6b398@nixpkgs.nixlore.dev>
References: <398402@nixpkgs.nixlore.dev> <398402.patch.902a72c6b398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398402#discussion_r2184190569
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sledtool/package.nix b/pkgs/by-name/sl/sledtool/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    mainProgram = "sledtool";
> +    description = "CLI tool to work with Sled key-value databases";
> +    homepage = "https://github.com/vi/sledtool";
> +    changelog = "https://github.com/vi/sledtool/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/vi/sledtool/releases/tag/${finalAttrs.src.tag}";
```
