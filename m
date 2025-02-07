From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: init at 0.1.0
Date: Fri, 07 Feb 2025 10:18:04 +0000
Message-ID: <373289.rc1946298394@nixpkgs.nixlore.dev>
In-Reply-To: <373289.rc1946283990@nixpkgs.nixlore.dev>
References: <373289@nixpkgs.nixlore.dev> <373289.rc1946283990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373289#discussion_r1946298394
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bold/package.nix b/pkgs/by-name/bo/bold/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [
> +    zig_0_13.hook
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "-v" ];
> +


> As its code lives in nixpkgs

I'm a fan of that

Never heard of it before, just tried it, felt faster too, added
