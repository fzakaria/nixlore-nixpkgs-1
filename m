From: "bmwagner18" <bmwagner18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Wed, 30 Apr 2025 01:02:09 +0000
Message-ID: <401003.rc2067694523@nixpkgs.nixlore.dev>
In-Reply-To: <401003.rc2062650575@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev> <401003.rc2062650575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#discussion_r2067694523
X-GitHub-Login: bmwagner18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snander/package.nix b/pkgs/by-name/sn/snander/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "-h";
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "^v\.(\d+\.\d+\.\d+)$"

I amended my personal fork's commit and force pushed it. The change is reflected in my personal repo, but the change didn't seem to propagate to this PR. Any suggestions?
