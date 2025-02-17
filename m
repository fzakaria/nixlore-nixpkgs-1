From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsonschema-cli: init at 0.29.0
Date: Mon, 17 Feb 2025 13:40:23 +0000
Message-ID: <382774.rc1958260955@nixpkgs.nixlore.dev>
In-Reply-To: <382774.patch.b69aac591a9f@nixpkgs.nixlore.dev>
References: <382774@nixpkgs.nixlore.dev> <382774.patch.b69aac591a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382774#discussion_r1958260955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  passthru = {
> +    tests = {

Are there no upstream tests?
