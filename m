From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatd: init at 1.1.0
Date: Sat, 24 Feb 2024 15:31:04 +0000
Message-ID: <291039.rc1501589571@nixpkgs.nixlore.dev>
In-Reply-To: <291039.patch.b0e43542f673@nixpkgs.nixlore.dev>
References: <291039@nixpkgs.nixlore.dev> <291039.patch.b0e43542f673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291039#discussion_r1501589571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatd/package.nix b/pkgs/by-name/ch/chatd/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      --replace 'this.host = "http://127.0.0.1:11434";' 'this.host = process.env.OLLAMA_HOST || "http://127.0.0.1:11434";'
> +  '';
> +
> +  buildPhase = ''
> +  runHook preBuild
> +
> +  runHook postBuild
> +  '';

```suggestion
```
we can probably just ommit this
