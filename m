From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-toolbox: init at 1.8.0
Date: Mon, 18 Aug 2025 06:06:28 +0000
Message-ID: <417565.rc2281375871@nixpkgs.nixlore.dev>
In-Reply-To: <417565.rc2280512212@nixpkgs.nixlore.dev>
References: <417565@nixpkgs.nixlore.dev> <417565.rc2280512212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417565#discussion_r2281375871
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genai-toolbox/package.nix b/pkgs/by-name/ge/genai-toolbox/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];

why should we add an empty update script?
