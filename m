From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] it-tools: init at 2024.10.22-7ca5933
Date: Tue, 05 Nov 2024 23:59:45 +0000
Message-ID: <350285.rc1830226546@nixpkgs.nixlore.dev>
In-Reply-To: <350285.patch.8b66100d577d@nixpkgs.nixlore.dev>
References: <350285@nixpkgs.nixlore.dev> <350285.patch.8b66100d577d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350285#discussion_r1830226546
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/it-tools/package.nix b/pkgs/by-name/it/it-tools/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    pnpm build
> +
> +    runHook postBuild
> +  '';

I'm not very familiar with pnpm but doesn't our hook run this by default, making this redundant?

cc @Scrumplex
