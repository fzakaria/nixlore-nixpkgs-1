From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sledtool: init at 0.1.3
Date: Thu, 17 Jul 2025 02:10:37 +0000
Message-ID: <398402.rc2212000895@nixpkgs.nixlore.dev>
In-Reply-To: <398402.patch.902a72c6b398@nixpkgs.nixlore.dev>
References: <398402@nixpkgs.nixlore.dev> <398402.patch.902a72c6b398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398402#discussion_r2212000895
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sledtool/package.nix b/pkgs/by-name/sl/sledtool/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = {
> +    mainProgram = "sledtool";
> +    description = "CLI tool to work with Sled key-value databases";
> +    homepage = "https://github.com/vi/sledtool";
> +    changelog = "https://github.com/vi/sledtool/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;

```suggestion
```
