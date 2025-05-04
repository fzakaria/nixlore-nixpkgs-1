From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sun, 04 May 2025 12:59:07 +0000
Message-ID: <403889.rc2072612350@nixpkgs.nixlore.dev>
In-Reply-To: <403889.rc2072610982@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev> <403889.rc2072610982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#discussion_r2072612350
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oakctl/package.nix b/pkgs/by-name/oa/oakctl/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "version" ];

Sorry I wasn’t very clear, you have to remove the `doInstallCheck`, `nativeInstallCheckInputs` and `versionCheckProgramArg`.
