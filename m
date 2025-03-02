From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 21:32:17 +0000
Message-ID: <385636.rc1976722820@nixpkgs.nixlore.dev>
In-Reply-To: <385636.rc1976720429@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev> <385636.rc1976720429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#discussion_r1976722820
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video2x/package.nix b/pkgs/by-name/vi/video2x/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    updateScript = gitUpdater { };

Thanks both for the inputs, learned a lot today 🧠 🤯
