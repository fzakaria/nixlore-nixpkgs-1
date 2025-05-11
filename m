From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsnip: init at 0.1.1
Date: Sun, 11 May 2025 11:02:06 +0000
Message-ID: <405966.rc2083488185@nixpkgs.nixlore.dev>
In-Reply-To: <405966.rc2083301611@nixpkgs.nixlore.dev>
References: <405966@nixpkgs.nixlore.dev> <405966.rc2083301611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405966#discussion_r2083488185
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitsnip/package.nix b/pkgs/by-name/gi/gitsnip/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "version";
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = " A CLI tool to download specific folders from a git repository";

Good catch. Fixed.
