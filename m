From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slipshow: init at 0.2.0
Date: Thu, 26 Jun 2025 17:14:53 +0000
Message-ID: <417039.rc2169528422@nixpkgs.nixlore.dev>
In-Reply-To: <417039.patch.220774315930@nixpkgs.nixlore.dev>
References: <417039@nixpkgs.nixlore.dev> <417039.patch.220774315930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417039#discussion_r2169528422
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slipshow/package.nix b/pkgs/by-name/sl/slipshow/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  nativeCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

This is missing a license.
